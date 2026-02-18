package com.nextaction.controller;

import com.nextaction.model.Goal;
import com.nextaction.model.NextAction;
import com.nextaction.service.NextActionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

/**
 * NextActionController.java
 * Handles all routes for the What Should I Do Next? app.
 *
 * Routes:
 *   GET  /          → home page (index.jsp)
 *   POST /recommend → processes goal form → result.jsp
 *   GET  /api/recommend → REST JSON endpoint
 */
@Controller
public class NextActionController {

    @Autowired
    private NextActionService nextActionService;

    /**
     * Home page — shows the goal input form
     */
    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("goal", new Goal());
        return "index"; // → WEB-INF/views/index.jsp
    }

    /**
     * Process form submission — returns ONE next action
     */
    @PostMapping("/recommend")
    public String recommend(@ModelAttribute Goal goal, Model model) {
        NextAction action = nextActionService.recommend(goal);
        model.addAttribute("action", action);
        model.addAttribute("goal", goal);
        return "result"; // → WEB-INF/views/result.jsp
    }

    /**
     * REST API — returns recommendation as JSON
     */
    @PostMapping("/api/recommend")
    @ResponseBody
    public NextAction recommendApi(@RequestBody Goal goal) {
        return nextActionService.recommend(goal);
    }
}
