package com.nextaction.service;

import com.nextaction.model.Goal;
import com.nextaction.model.NextAction;
import org.springframework.stereotype.Service;

/**
 * NextActionService.java
 * Core service that analyses goal + available time
 * and returns ONE specific next action to take right now.
 */
@Service
public class NextActionService {

    /**
     * Main method — takes a Goal and returns ONE next action.
     * Logic: category + priority + time → specific action
     */
    public NextAction recommend(Goal goal) {
        String category = goal.getCategory().toUpperCase();
        String priority = goal.getPriority().toUpperCase();
        int minutes = goal.getAvailableMinutes();

        return switch (category) {
            case "HEALTH"   -> healthAction(priority, minutes, goal.getTitle());
            case "CAREER"   -> careerAction(priority, minutes, goal.getTitle());
            case "LEARNING" -> learningAction(priority, minutes, goal.getTitle());
            case "FINANCE"  -> financeAction(priority, minutes, goal.getTitle());
            case "PERSONAL" -> personalAction(priority, minutes, goal.getTitle());
            default         -> defaultAction(goal.getTitle(), minutes);
        };
    }

    // ── HEALTH Actions ────────────────────────────────────────────────
    private NextAction healthAction(String priority, int minutes, String goal) {
        if (minutes <= 10) {
            return new NextAction(
                "Do 10 deep breaths + drink a full glass of water",
                "Micro habits compound over time. Even 10 minutes of intentional action moves you toward '" + goal + "'.",
                10,
                "Set a recurring daily alarm so this becomes automatic.",
                "HEALTH", "LOW"
            );
        } else if (minutes <= 30) {
            return new NextAction(
                "Go for a 20-minute brisk walk — no phone, just movement",
                "Walking 20 mins daily reduces stress by 40% and directly supports '" + goal + "'.",
                20,
                "Put on shoes right now before your brain talks you out of it.",
                "HEALTH", "MEDIUM"
            );
        } else {
            return new NextAction(
                "Complete a full workout session: 10 min warmup + 30 min strength/cardio + 5 min stretch",
                "A full session gives you the biggest push toward '" + goal + "'. You have enough time — use it.",
                45,
                "Lay out your workout clothes NOW to remove friction.",
                "HEALTH", "HIGH"
            );
        }
    }

    // ── CAREER Actions ────────────────────────────────────────────────
    private NextAction careerAction(String priority, int minutes, String goal) {
        if (minutes <= 15) {
            return new NextAction(
                "Update 3 bullet points on your LinkedIn profile or resume",
                "15 minutes of focused resume work directly advances '" + goal + "'. Small improvements compound.",
                15,
                "Focus on quantifiable achievements — numbers stand out to recruiters.",
                "CAREER", "LOW"
            );
        } else if (minutes <= 30) {
            return new NextAction(
                "Send ONE cold email or connection request to someone in your target field",
                "One meaningful outreach per day = 30 new connections per month toward '" + goal + "'.",
                25,
                "Personalize the first line — reference their recent work or post.",
                "CAREER", "MEDIUM"
            );
        } else {
            return new NextAction(
                "Work on one project feature or portfolio piece for 45 focused minutes",
                "Deep work sessions are how '" + goal + "' becomes real. No distractions for 45 mins.",
                45,
                "Use Pomodoro: 25 min focus, 5 min break. Phone in another room.",
                "CAREER", "HIGH"
            );
        }
    }

    // ── LEARNING Actions ──────────────────────────────────────────────
    private NextAction learningAction(String priority, int minutes, String goal) {
        if (minutes <= 15) {
            return new NextAction(
                "Read ONE article or watch ONE 10-minute video on your topic",
                "Consistent 10-minute learning sessions build stronger retention than occasional long sessions for '" + goal + "'.",
                10,
                "Take 3 bullet point notes immediately after — this doubles retention.",
                "LEARNING", "LOW"
            );
        } else if (minutes <= 30) {
            return new NextAction(
                "Complete ONE chapter, lesson, or exercise from your current course",
                "Finishing units gives dopamine hits that keep you progressing toward '" + goal + "'.",
                25,
                "Don't skip ahead — mastery at each step prevents gaps later.",
                "LEARNING", "MEDIUM"
            );
        } else {
            return new NextAction(
                "Build something small using what you just learned — a mini project or exercise",
                "Active application is 3x more effective than passive reading for '" + goal + "'. Build to remember.",
                50,
                "It doesn't have to be perfect — done is better than perfect.",
                "LEARNING", "HIGH"
            );
        }
    }

    // ── FINANCE Actions ───────────────────────────────────────────────
    private NextAction financeAction(String priority, int minutes, String goal) {
        if (minutes <= 15) {
            return new NextAction(
                "Review last week's transactions and categorize your spending",
                "Awareness is the first step. You can't improve what you don't track — directly tied to '" + goal + "'.",
                10,
                "Use a simple spreadsheet or app. Even 10 mins of tracking changes behaviour.",
                "FINANCE", "LOW"
            );
        } else if (minutes <= 30) {
            return new NextAction(
                "Set up or review your monthly budget — assign every rupee a job",
                "A written budget is the #1 financial habit that directly accelerates '" + goal + "'.",
                25,
                "Follow 50/30/20 rule: 50% needs, 30% wants, 20% savings/debt.",
                "FINANCE", "MEDIUM"
            );
        } else {
            return new NextAction(
                "Research ONE investment option or savings account that fits your goal",
                "One hour of financial research now can compound into significant returns for '" + goal + "'.",
                45,
                "Compare 3 options before deciding. Knowledge removes fear of investing.",
                "FINANCE", "HIGH"
            );
        }
    }

    // ── PERSONAL Actions ──────────────────────────────────────────────
    private NextAction personalAction(String priority, int minutes, String goal) {
        if (minutes <= 15) {
            return new NextAction(
                "Write 3 things you're grateful for + 1 thing you'll do differently today",
                "Journaling 10 mins daily improves clarity and emotional regulation, supporting '" + goal + "'.",
                10,
                "Be specific — 'I'm grateful for my morning coffee' beats vague entries.",
                "PERSONAL", "LOW"
            );
        } else if (minutes <= 30) {
            return new NextAction(
                "Call or message ONE person you've been meaning to reconnect with",
                "Relationships are the #1 predictor of life satisfaction. This directly serves '" + goal + "'.",
                20,
                "Don't overthink the message — 'Hey, been thinking of you. How are you?' works perfectly.",
                "PERSONAL", "MEDIUM"
            );
        } else {
            return new NextAction(
                "Do ONE thing purely for yourself with zero guilt — read, create, rest, explore",
                "Personal recharge is not selfish — it's essential fuel for everything else, including '" + goal + "'.",
                45,
                "Put your phone on Do Not Disturb. This time is yours.",
                "PERSONAL", "LOW"
            );
        }
    }

    // ── Default fallback ──────────────────────────────────────────────
    private NextAction defaultAction(String goal, int minutes) {
        return new NextAction(
            "Write down the single SMALLEST step toward '" + goal + "' and do it right now",
            "Clarity beats motivation. The smallest action breaks inertia and creates momentum.",
            minutes,
            "Start with 2 minutes. If you keep going, great. If not, you still did something.",
            "PERSONAL", "LOW"
        );
    }
}
