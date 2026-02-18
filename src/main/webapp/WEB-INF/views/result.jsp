<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Your Next Action</title>
  <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;700;800&family=DM+Mono:wght@300;400;500&display=swap" rel="stylesheet"/>
  <style>
    :root {
      --bg: #0c0c0e;
      --card: #141418;
      --border: rgba(255,255,255,0.07);
      --accent: #c8f135;
      --accent2: #5b8cff;
      --text: #f0f0f0;
      --muted: #555;
    }

    * { margin:0; padding:0; box-sizing:border-box; }

    body {
      background: var(--bg);
      color: var(--text);
      font-family: 'DM Mono', monospace;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 24px;
      position: relative;
      overflow-x: hidden;
    }

    body::before {
      content: '';
      position: fixed;
      inset: 0;
      background-image:
        linear-gradient(rgba(200,241,53,0.03) 1px, transparent 1px),
        linear-gradient(90deg, rgba(200,241,53,0.03) 1px, transparent 1px);
      background-size: 40px 40px;
      pointer-events: none;
    }

    .container {
      width: 100%;
      max-width: 580px;
      position: relative;
      z-index: 1;
    }

    /* Back link */
    .back {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      font-size: 11px;
      letter-spacing: 2px;
      color: var(--muted);
      text-decoration: none;
      text-transform: uppercase;
      margin-bottom: 32px;
      transition: color 0.2s;
    }
    .back:hover { color: var(--accent); }

    /* Goal context */
    .context {
      margin-bottom: 28px;
      animation: fadeUp 0.5s ease both;
    }
    .context-label {
      font-size: 10px;
      letter-spacing: 3px;
      color: var(--muted);
      text-transform: uppercase;
      margin-bottom: 6px;
    }
    .context-goal {
      font-family: 'Syne', sans-serif;
      font-size: 22px;
      font-weight: 700;
      color: #fff;
    }
    .context-meta {
      display: flex;
      gap: 12px;
      margin-top: 8px;
      flex-wrap: wrap;
    }
    .meta-chip {
      font-size: 10px;
      letter-spacing: 1px;
      color: #777;
      background: rgba(255,255,255,0.04);
      border: 1px solid var(--border);
      padding: 3px 10px;
      border-radius: 99px;
    }

    /* Main action card */
    .action-card {
      background: var(--card);
      border: 1px solid rgba(200,241,53,0.2);
      border-radius: 20px;
      padding: 32px;
      position: relative;
      overflow: hidden;
      animation: fadeUp 0.5s ease 0.1s both;
      margin-bottom: 16px;
    }
    /* Top accent line */
    .action-card::before {
      content: '';
      position: absolute;
      top: 0; left: 0; right: 0;
      height: 3px;
      background: linear-gradient(90deg, var(--accent), transparent);
    }

    .action-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 20px;
    }
    .action-badge {
      font-size: 9px;
      letter-spacing: 3px;
      color: var(--accent);
      text-transform: uppercase;
      border: 1px solid rgba(200,241,53,0.3);
      padding: 4px 12px;
      border-radius: 99px;
    }
    .energy-badge {
      font-size: 9px;
      letter-spacing: 2px;
      padding: 4px 12px;
      border-radius: 99px;
      text-transform: uppercase;
    }
    .energy-HIGH   { background: rgba(255,80,80,0.1);   color: #ff5050; border: 1px solid rgba(255,80,80,0.2); }
    .energy-MEDIUM { background: rgba(255,180,50,0.1);  color: #ffb432; border: 1px solid rgba(255,180,50,0.2); }
    .energy-LOW    { background: rgba(107,203,119,0.1); color: #6bcb77; border: 1px solid rgba(107,203,119,0.2); }

    /* The ONE action */
    .action-text {
      font-family: 'Syne', sans-serif;
      font-size: 26px;
      font-weight: 800;
      color: #fff;
      line-height: 1.3;
      margin-bottom: 20px;
    }

    /* Timer */
    .timer-row {
      display: flex;
      align-items: center;
      gap: 10px;
      margin-bottom: 20px;
    }
    .timer-circle {
      width: 56px; height: 56px;
      border-radius: 50%;
      background: rgba(200,241,53,0.1);
      border: 2px solid rgba(200,241,53,0.3);
      display: flex; flex-direction: column;
      align-items: center; justify-content: center;
      flex-shrink: 0;
    }
    .timer-num {
      font-family: 'Syne', sans-serif;
      font-size: 18px;
      font-weight: 800;
      color: var(--accent);
      line-height: 1;
    }
    .timer-unit { font-size: 8px; color: var(--muted); letter-spacing: 1px; }
    .timer-text { font-size: 12px; color: #888; line-height: 1.5; }

    .divider { height: 1px; background: var(--border); margin: 20px 0; }

    /* Why section */
    .why-label {
      font-size: 9px;
      letter-spacing: 3px;
      color: var(--muted);
      text-transform: uppercase;
      margin-bottom: 8px;
    }
    .why-text {
      font-size: 13px;
      color: #999;
      line-height: 1.7;
    }

    /* Tip box */
    .tip-box {
      background: rgba(91,140,255,0.07);
      border: 1px solid rgba(91,140,255,0.15);
      border-left: 3px solid var(--accent2);
      border-radius: 0 10px 10px 0;
      padding: 14px 16px;
      margin-top: 20px;
    }
    .tip-label {
      font-size: 9px;
      letter-spacing: 2px;
      color: var(--accent2);
      text-transform: uppercase;
      margin-bottom: 6px;
    }
    .tip-text { font-size: 12px; color: #8aabff; line-height: 1.6; }

    /* Action buttons */
    .buttons {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 12px;
      margin-top: 16px;
      animation: fadeUp 0.5s ease 0.25s both;
    }
    .btn-primary {
      padding: 14px;
      background: var(--accent);
      border: none;
      border-radius: 12px;
      color: #0c0c0e;
      font-family: 'Syne', sans-serif;
      font-size: 13px;
      font-weight: 800;
      cursor: pointer;
      letter-spacing: 1px;
      text-transform: uppercase;
      transition: all 0.2s;
      text-align: center;
      text-decoration: none;
      display: block;
    }
    .btn-primary:hover { transform: translateY(-2px); box-shadow: 0 8px 24px rgba(200,241,53,0.25); }

    .btn-secondary {
      padding: 14px;
      background: transparent;
      border: 1px solid var(--border);
      border-radius: 12px;
      color: #888;
      font-family: 'DM Mono', monospace;
      font-size: 12px;
      cursor: pointer;
      letter-spacing: 1px;
      text-transform: uppercase;
      transition: all 0.2s;
      text-align: center;
      text-decoration: none;
      display: block;
    }
    .btn-secondary:hover { border-color: rgba(200,241,53,0.3); color: var(--accent); }

    /* Timer section at bottom */
    .countdown-section {
      background: var(--card);
      border: 1px solid var(--border);
      border-radius: 16px;
      padding: 24px;
      text-align: center;
      margin-top: 16px;
      animation: fadeUp 0.5s ease 0.3s both;
    }
    .countdown-label { font-size: 10px; letter-spacing: 2px; color: var(--muted); text-transform: uppercase; margin-bottom: 12px; }
    .countdown-display {
      font-family: 'Syne', sans-serif;
      font-size: 52px;
      font-weight: 800;
      color: var(--accent);
      letter-spacing: 4px;
      margin-bottom: 16px;
    }
    .countdown-btns { display: flex; gap: 10px; justify-content: center; }
    .cd-btn {
      padding: 10px 24px;
      border-radius: 10px;
      font-family: 'DM Mono', monospace;
      font-size: 12px;
      cursor: pointer;
      letter-spacing: 1px;
      text-transform: uppercase;
      transition: all 0.2s;
      border: 1px solid var(--border);
      background: transparent;
      color: #888;
    }
    .cd-btn.start { background: var(--accent); color: #0c0c0e; border-color: var(--accent); font-weight: 700; }
    .cd-btn:hover { opacity: 0.85; }

    @keyframes fadeUp {
      from { opacity:0; transform:translateY(20px); }
      to   { opacity:1; transform:translateY(0); }
    }
  </style>
</head>
<body>

<div class="container">

  <a href="/" class="back">← Back to goals</a>

  <!-- Goal context -->
  <div class="context">
    <div class="context-label">Your goal</div>
    <div class="context-goal">${goal.title}</div>
    <div class="context-meta">
      <span class="meta-chip">${goal.category}</span>
      <span class="meta-chip">${goal.priority} PRIORITY</span>
      <span class="meta-chip">${goal.availableMinutes} MIN AVAILABLE</span>
    </div>
  </div>

  <!-- Main action card -->
  <div class="action-card">
    <div class="action-header">
      <div class="action-badge">⚡ Do This Now</div>
      <div class="energy-badge energy-${action.energy}">${action.energy} energy</div>
    </div>

    <div class="action-text">${action.action}</div>

    <div class="timer-row">
      <div class="timer-circle">
        <div class="timer-num">${action.estimatedMinutes}</div>
        <div class="timer-unit">MIN</div>
      </div>
      <div class="timer-text">
        This action is designed to fit<br/>
        within your available time window.
      </div>
    </div>

    <div class="divider"></div>

    <div class="why-label">Why this action?</div>
    <div class="why-text">${action.why}</div>

    <div class="tip-box">
      <div class="tip-label">💡 Pro Tip</div>
      <div class="tip-text">${action.tip}</div>
    </div>
  </div>

  <!-- Buttons -->
  <div class="buttons">
    <a href="/" class="btn-secondary">← Try Another Goal</a>
    <a href="#timer" class="btn-primary" onclick="startTimer()">▶ Start Timer</a>
  </div>

  <!-- Countdown Timer -->
  <div class="countdown-section" id="timer">
    <div class="countdown-label">Focus Timer</div>
    <div class="countdown-display" id="countdownDisplay">
      ${action.estimatedMinutes}:00
    </div>
    <div class="countdown-btns">
      <button class="cd-btn start" onclick="startTimer()">▶ Start</button>
      <button class="cd-btn" onclick="pauseTimer()">⏸ Pause</button>
      <button class="cd-btn" onclick="resetTimer()">↺ Reset</button>
    </div>
  </div>

</div>

<script>
  const totalSeconds = ${action.estimatedMinutes} * 60;
  let remaining = totalSeconds;
  let interval = null;
  let running = false;

  function pad(n) { return String(n).padStart(2, '0'); }

  function updateDisplay() {
    const m = Math.floor(remaining / 60);
    const s = remaining % 60;
    document.getElementById('countdownDisplay').textContent = pad(m) + ':' + pad(s);
  }

  function startTimer() {
    if (running) return;
    running = true;
    interval = setInterval(() => {
      if (remaining <= 0) {
        clearInterval(interval);
        running = false;
        document.getElementById('countdownDisplay').textContent = '✓ Done!';
        document.getElementById('countdownDisplay').style.color = '#6bcb77';
        return;
      }
      remaining--;
      updateDisplay();
    }, 1000);
  }

  function pauseTimer() {
    clearInterval(interval);
    running = false;
  }

  function resetTimer() {
    clearInterval(interval);
    running = false;
    remaining = totalSeconds;
    document.getElementById('countdownDisplay').style.color = 'var(--accent)';
    updateDisplay();
  }
</script>

</body>
</html>
