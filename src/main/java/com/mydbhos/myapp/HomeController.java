package com.mydbhos.myapp;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

import javax.servlet.http.HttpSession;

import com.google.gson.*;
import com.mydbhos.myapp.reservation.service.ReservationService;

import okhttp3.*;
import okhttp3.RequestBody;
import org.springframework.web.bind.annotation.ResponseBody;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;

@Controller
public class HomeController {
    @Autowired
    private ReservationService Service;

    private static final Logger logger = LoggerFactory.getLogger(HomeController.class);

    // ✅ 실제 OpenAI API 키 사용
    private static final String OPENAI_API_KEY = "";
   // 보안상 api제거

    @RequestMapping(value = "/", method = RequestMethod.GET)
    public String home(Locale locale, Model model, HttpSession session) {
        logger.info("서버오픈 {}.", locale);

        // 서버 시간
        String formattedDate = new SimpleDateFormat("yyyy-MM-dd HH:mm").format(new Date());
        model.addAttribute("serverTime", formattedDate);

        // 날씨 정보
        try {
            String apiKey = "";
            String url = "https://api.openweathermap.org/data/2.5/weather?q=Daejeon&appid=" + apiKey + "&units=metric&lang=kr";

            RestTemplate restTemplate = new RestTemplate();
            String result = restTemplate.getForObject(url, String.class);

            JsonObject root = JsonParser.parseString(result).getAsJsonObject();
            String description = root.getAsJsonArray("weather").get(0).getAsJsonObject().get("description").getAsString();
            String icon = root.getAsJsonArray("weather").get(0).getAsJsonObject().get("icon").getAsString();
            double temp = root.getAsJsonObject("main").get("temp").getAsDouble();

            model.addAttribute("weatherDescription", description);
            model.addAttribute("weatherIcon", icon);
            model.addAttribute("weatherTemp", temp);

        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("weatherDescription", "날씨 정보를 불러오지 못했습니다");
            model.addAttribute("weatherIcon", "01d");
            model.addAttribute("weatherTemp", "N/A");
        }

        // 이전 GPT 결과
        model.addAttribute("lastSymptom", session.getAttribute("lastSymptom"));
        model.addAttribute("lastRecommendation", session.getAttribute("lastRecommendation"));

        return "home";
    }

    @GetMapping("/hospitalMap")
    public String hospitalMap() {
        return "redirect:/hospital/map";
    }

    // ✅ 증상 입력 → GPT 진료과 추천
    @PostMapping(value = "/getDepartment", produces = "text/plain; charset=UTF-8")
    @ResponseBody
    public String getDepartmentBySymptom(@RequestParam("symptom") String symptom, HttpSession session) {
        String prompt = "다음 증상에 대해 어떤 진료과에 가야 할지 간단히 한국어로 추천해줘. 증상: " + symptom;
        String reply = "추천 결과를 가져올 수 없습니다.";

        try {
            OkHttpClient client = new OkHttpClient();

            // 요청 JSON 생성
            JsonObject json = new JsonObject();
            json.addProperty("model", "gpt-3.5-turbo");

            JsonArray messages = new JsonArray();
            JsonObject userMsg = new JsonObject();
            userMsg.addProperty("role", "user");
            userMsg.addProperty("content", prompt);
            messages.add(userMsg);
            json.add("messages", messages);

            RequestBody body = RequestBody.create(json.toString(), MediaType.parse("application/json"));

            // ✅ Bearer + 공백 + API 키 (공백 필수!)
            Request request = new Request.Builder()
                    .url("https://api.openai.com/v1/chat/completions")
                    .header("Authorization", "Bearer " + OPENAI_API_KEY) // ← 공백 있음!!
                    .post(body)
                    .build();

            try (Response response = client.newCall(request).execute()) {
                System.out.println("응답 코드: " + response.code());

                if (response.isSuccessful() && response.body() != null) {
                    String responseBody = response.body().string();
                    System.out.println("GPT 응답 본문: " + responseBody);

                    JsonObject responseJson = JsonParser.parseString(responseBody).getAsJsonObject();
                    reply = responseJson
                            .getAsJsonArray("choices").get(0).getAsJsonObject()
                            .get("message").getAsJsonObject()
                            .get("content").getAsString();

                    // 세션 저장
                    session.setAttribute("lastSymptom", symptom);
                    session.setAttribute("lastRecommendation", reply);
                } else {
                    System.out.println("GPT 호출 실패! 응답코드: " + response.code());
                }

            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return reply;
    }
}
