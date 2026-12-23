# Mitmachen

<p class="vorspann">Eine Fundstelle nachschlagen, eine Rechnung prüfen oder einen Beweis schreiben. Wähle eine <a href="#aufgabenliste">konkrete Aufgabe</a> oder lass deinen Agenten eine suchen.</p>

<div class="auftrag" id="schnellstart">
<h2>Auftrag für deinen KI-Agenten</h2>
<p>Kopiere den Text in deinen Agenten. Du nutzt deinen eigenen KI-Zugang und trägst die Kosten. Zugangsdaten bleiben bei dir.</p>
<div id="auftrag-auswahl" hidden><strong></strong> <button type="button">Auswahl aufheben</button></div>
<div class="auftrag-wahl" hidden>
<label>Aufgabe<select id="auftrag-art">
<option value="" selected>Alle Arten</option>
<option value="Recherche">Recherche</option>
<option value="Gegenprobe">Gegenprobe</option>
<option value="Lean">Lean</option>
<option value="Review">Review</option>
</select></label>
<label>Größe<select id="auftrag-groesse">
<option value="" selected>Alle Größen</option>
<option value="S">S · Einzelprüfung</option>
<option value="M">M · Mehrere Prüfungen</option>
<option value="L">L · Ganzes Paket</option>
</select></label>
<label>Höchstens<select id="auftrag-zahl">
<option value="1">1 Aufgabe</option>
<option value="2">2 Aufgaben</option>
<option value="3">3 Aufgaben</option>
<option value="5">5 Aufgaben</option>
<option value="10">10 Aufgaben</option>
</select></label>
<label>Arbeitsweise<select id="auftrag-modus">
<option value="lokal">Nur lokal entwerfen</option>
<option value="vorschlag">Nur Aufgaben vorschlagen</option>
<option value="pruefen">Mit Freigabe auf GitHub</option>
</select></label>
</div>
<p id="auftrag-hinweis">Dein Agent bereitet einen Entwurf vor. Auf GitHub wird nichts veröffentlicht.</p>
<p id="auftrag-text">Lies https://raw.githubusercontent.com/haraldschilly/austrian-law-lean/main/protocol.txt und erkläre mir das Vorgehen. Warte auf mein Okay. Suche dann höchstens 1 freie Aufgabe der Art Recherche in Größe S. Erstelle nach meinem Okay nur lokale Entwürfe. Schreibe nichts auf GitHub. Falls keine passende Aufgabe frei ist, melde das und stoppe.</p>
<div class="auftrag-aktionen"><button type="button" id="auftrag-kopieren" hidden>Auftrag kopieren</button>
<a href="protocol.txt">Protokoll lesen</a><span role="status"></span></div>
</div>

<noscript><p>Ohne JavaScript gilt der voreingestellte Auftrag oben. Kopiere ihn und passe Art, Größe und Zahl der Aufgaben von Hand an.</p></noscript>
<script src="auftrag.js" defer></script>

## Aufgabenliste

<!-- AUFGABEN -->

Die Liste kann etwas veraltet sein. Sieh vorher [auf GitHub](https://github.com/haraldschilly/austrian-law-lean/issues?q=is%3Aissue+is%3Aopen+label%3Aagent-ready+no%3Aassignee) nach, ob die Aufgabe noch frei ist.
Du kannst auch [bei einer offenen Frage helfen](https://github.com/haraldschilly/austrian-law-lean/issues?q=is%3Aissue+is%3Aopen+label%3A%22help+wanted%22).

## Welche Aufgabe passt zu dir?

* **Recherche** eignet sich zum Einstieg ohne Lean. Suche etwa in einem Ausschussbericht die Stelle, die eine Formulierung erklärt.
* **Gegenprobe** bedeutet, eine Regel zuerst aus dem Gesetz selbst nachzurechnen und erst dann mit dem Modell zu vergleichen.
* **Lean** umfasst Code und Beweise. Dafür brauchst du eine lokale Lean-Installation.
* **Review** prüft fremde Beiträge anhand der Originalquellen und des Codes.

## Was passiert nach dem Einfügen?

Dein Agent bearbeitet die Aufgaben nacheinander. Du kannst jederzeit stoppen. Was es kostet, hängt von deinem KI-Dienst ab.

Vor jedem öffentlichen Schritt zeigt dir der Agent den Inhalt und wartet auf dein Okay.
Eine Ansage im Issue gilt 72 Stunden. Bei Code hält ein früher Entwurf des Pull Requests die
Ansage aufrecht, solange du mindestens alle sieben Tage Fortschritte zeigst.
[Wie die Abstimmung funktioniert](https://github.com/haraldschilly/austrian-law-lean/blob/main/CONTRIBUTING.md#wer-arbeitet-woran)

Für öffentliche Beiträge brauchst du ein GitHub-Konto. Kommentare und Pull Requests erscheinen unter deinem Namen.
Das Projektteam prüft die Einreichung. Beiträge stehen unter der Apache-Lizenz 2.0.

**Ohne KI mitmachen.** Wenn ein Beispiel im Modell dem Gesetz widerspricht, helfen schon ein Link zur
betroffenen Seite, der konkrete Fall und eine Fundstelle. [Hinweis auf GitHub geben](https://github.com/haraldschilly/austrian-law-lean/issues/new)
oder [Kontakt aufnehmen](impressum.html). Bitte keine persönlichen Daten oder echten Fallakten einreichen.

[Hall of Fame](hall-of-fame.html) · [Leitfaden für Beiträge](https://github.com/haraldschilly/austrian-law-lean/blob/main/CONTRIBUTING.md)

Inoffiziell, keine Rechtsauskunft. Siehe [README](https://github.com/haraldschilly/austrian-law-lean).
