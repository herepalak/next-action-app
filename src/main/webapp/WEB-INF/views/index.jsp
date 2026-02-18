<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>What Should I Do Next?</title>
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

    /* Background grid */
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

    /* Glow blob */
    body::after {
      content: '';
      position: fixed;
      top: -200px; left: 50%;
      transform: translateX(-50%);
      width: 600px; height: 400px;
      background: radial-gradient(ellipse, rgba(200,241,53,0.06) 0%, transparent 70%);
      pointer-events: none;
    }

    .container {
      width: 100%;
      max-width: 540px;
      position: relative;
      z-index: 1;
    }

    /* Header */
    .header {
      margin-bottom: 40px;
      animation: fadeUp 0.6s ease both;
    }
    .tag {
      display: inline-block;
      font-size: 10px;
      letter-spacing: 3px;
      color: var(--accent);
      text-transform: uppercase;
      border: 1px solid rgba(200,241,53,0.3);
      padding: 4px 12px;
      border-radius: 99px;
      margin-bottom: 16px;
    }
    h1 {
      font-family: 'Syne', sans-serif;
      font-size: 42px;
      font-weight: 800;
      line-height: 1.1;
      color: #fff;
    }
    h1 span {
      color: var(--accent);
      font-style: italic;
    }
    .subtitle {
      margin-top: 12px;
      font-size: 13px;
      color: var(--muted);
      line-height: 1.7;
    }

    /* Card */
    .card {
      background: var(--card);
      border: 1px solid var(--border);
      border-radius: 20px;
      padding: 32px;
      animation: fadeUp 0.6s ease 0.15s both;
    }

    .field {
      margin-bottom: 20px;
    }
    label {
      display: block;
      font-size: 10px;
      letter-spacing: 2px;
      color: var(--muted);
      text-transform: uppercase;
      margin-bottom: 8px;
    }

    input[type="text"],
    textarea,
    select {
      width: 100%;
      background: rgba(255,255,255,0.04);
      border: 1px solid var(--border);
      border-radius: 10px;
      color: var(--text);
      font-family: 'DM Mono', monospace;
      font-size: 14px;
      padding: 12px 16px;
      outline: none;
      transition: border 0.2s, box-shadow 0.2s;
      appearance: none;
    }
    input:focus, textarea:focus, select:focus {
      border-color: rgba(200,241,53,0.4);
      box-shadow: 0 0 0 3px rgba(200,241,53,0.06);
    }
    textarea { resize: none; height: 80px; }
    select option { background: #1a1a1e; }

    /* Time slider */
    .time-display {
      text-align: center;
      font-family: 'Syne', sans-serif;
      font-size: 36px;
      font-weight: 800;
      color: var(--accent);
      margin-bottom: 8px;
    }
    .time-display span {
      font-size: 14px;
      font-family: 'DM Mono', monospace;
      color: var(--muted);
      font-weight: 400;
    }
    input[type="range"] {
      width: 100%;
      height: 4px;
      background: rgba(255,255,255,0.1);
      border-radius: 99px;
      outline: none;
      border: none;
      cursor: pointer;
      accent-color: var(--accent);
      padding: 0;
    }
    .time-labels {
      display: flex;
      justify-content: space-between;
      font-size: 10px;
      color: var(--muted);
      margin-top: 6px;
    }

    /* Category + Priority Grid */
    .grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 14px; }

    /* Submit button */
    .btn {
      width: 100%;
      margin-top: 8px;
      padding: 16px;
      background: var(--accent);
      border: none;
      border-radius: 12px;
      color: #0c0c0e;
      font-family: 'Syne', sans-serif;
      font-size: 15px;
      font-weight: 800;
      letter-spacing: 1px;
      cursor: pointer;
      transition: transform 0.15s, box-shadow 0.15s, opacity 0.15s;
      text-transform: uppercase;
    }
    .btn:hover {
      transform: translateY(-2px);
      box-shadow: 0 8px 30px rgba(200,241,53,0.3);
    }
    .btn:active { transform: translateY(0); }

    /* Divider */
    .divider {
      height: 1px;
      background: var(--border);
      margin: 24px 0;
    }

    /* Examples */
    .examples {
      margin-top: 24px;
      animation: fadeUp 0.6s ease 0.3s both;
    }
    .examples-label {
      font-size: 10px;
      letter-spacing: 2px;
      color: var(--muted);
      text-transform: uppercase;
      margin-bottom: 12px;
    }
    .example-chips {
      display: flex;
      flex-wrap: wrap;
      gap: 8px;
    }
    .chip {
      background: rgba(255,255,255,0.04);
      border: 1px solid var(--border);
      border-radius: 99px;
      padding: 6px 14px;
      font-size: 12px;
      color: #888;
      cursor: pointer;
      transition: all 0.2s;
    }
    .chip:hover {
      border-color: rgba(200,241,53,0.3);
      color: var(--accent);
      background: rgba(200,241,53,0.05);
    }

    @keyframes fadeUp {
      from { opacity:0; transform:translateY(20px); }
      to   { opacity:1; transform:translateY(0); }
    }
  </style>
</head>
<body>

<div class="container">

  <div class="header">
    <div class="tag">⚡ Focus Engine</div>
    <h1>What should<br/>I do <span>next?</span></h1>
    <p class="subtitle">Tell me your goal and how much time you have.<br/>I'll give you ONE clear action to take right now.</p>
  </div>

  <div class="card">
    <form action="/recommend" method="post">

      <div class="field">
        <label>Your Goal</label>
        <input type="text" name="title" placeholder="e.g. Get fit, Learn React, Save money..." required/>
      </div>

      <div class="field">
        <label>Describe it (optional)</label>
        <textarea name="description" placeholder="Any more context about your goal..."></textarea>
      </div>

      <div class="grid-2">
        <div class="field">
          <label>Category</label>
          <select name="category">
            <option value="HEALTH">💪 Health</option>
            <option value="CAREER">💼 Career</option>
            <option value="LEARNING">📚 Learning</option>
            <option value="FINANCE">💰 Finance</option>
            <option value="PERSONAL">🌱 Personal</option>
          </select>
        </div>
        <div class="field">
          <label>Priority</label>
          <select name="priority">
            <option value="HIGH">🔥 High</option>
            <option value="MEDIUM">⚡ Medium</option>
            <option value="LOW">🌿 Low</option>
          </select>
        </div>
      </div>

      <div class="field">
        <label>Time Available</label>
        <div class="time-display">
          <span id="timeVal">30</span> <span>minutes</span>
        </div>
        <input type="range" name="availableMinutes" id="timeSlider"
               min="5" max="120" step="5" value="30"
               oninput="document.getElementById('timeVal').textContent = this.value"/>
        <div class="time-labels">
          <span>5 min</span>
          <span>30 min</span>
          <span>1 hr</span>
          <span>2 hrs</span>
        </div>
      </div>

      <div class="divider"></div>

      <button type="submit" class="btn">→ Tell Me What To Do</button>

    </form>
  </div>

  <div class="examples">
    <div class="examples-label">Try an example</div>
    <div class="example-chips">
      <div class="chip" onclick="fillExample('Get fit and lose weight', 'HEALTH', 'HIGH', 30)">💪 Get fit</div>
      <div class="chip" onclick="fillExample('Land a software job', 'CAREER', 'HIGH', 45)">💼 Get a job</div>
      <div class="chip" onclick="fillExample('Learn Python programming', 'LEARNING', 'MEDIUM', 25)">📚 Learn Python</div>
      <div class="chip" onclick="fillExample('Save for a house', 'FINANCE', 'HIGH', 15)">🏠 Save money</div>
      <div class="chip" onclick="fillExample('Improve mental health', 'PERSONAL', 'MEDIUM', 10)">🌱 Mental health</div>
    </div>
  </div>

</div>

<script>
function fillExample(title, category, priority, minutes) {
  document.querySelector('input[name="title"]').value = title;
  document.querySelector('select[name="category"]').value = category;
  document.querySelector('select[name="priority"]').value = priority;
  document.querySelector('input[name="availableMinutes"]').value = minutes;
  document.getElementById('timeVal').textContent = minutes;
}
</script>

</body>
</html>
