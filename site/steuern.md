# Steuern und Abgaben

Wer in Österreich wohnt, arbeitet oder ein Unternehmen führt, zahlt an viele Stellen: Einkommensteuer, Umsatzsteuer,
Sozialversicherung, Grundsteuer, Gebühren für Rechtsgeschäfte (die Miete einer Wohnung ist davon befreit), die Hundeabgabe der Gemeinde und vieles mehr. Diese Seite
zählt auf, welche davon es gibt, **auf welchem Gesetz sie beruhen** (mit Paragraph und Link in den Gesetzestext im
[RIS](https://www.ris.bka.gv.at)) und **ob das Projekt sie im Modell nachrechnet**. Sie ist für alle gedacht, auch ohne
Jusstudium: Wer wissen will, woher eine Abgabe kommt, findet das Gesetz; wer wissen will, wie sie sich im Modell verhält,
findet das Modul.

<div class="warnung">
<b>Inoffiziell, keine Rechtsauskunft.</b> Die Liste ist eine Übersicht, kein Steuerratgeber. Beträge und Sätze stehen nur
dort, wo sie im Gesetzestext gelesen wurden, mit dem Stand vom 7. Dezember 2026; sie ändern sich laufend. Verbindlich ist
nur der im Bundesgesetzblatt oder Landesgesetzblatt kundgemachte Text. Im Zweifel fragen Sie die Finanzverwaltung, eine
Steuerberaterin oder einen Steuerberater.
</div>

<!-- STEUERN_KENNZAHL -->

## Wie viele Steuern gibt es?

Immer wieder heißt es, Österreich habe „über 100 Steuern“. **Eine Quelle für diese Zahl haben wir nicht gefunden**: Bei der
Recherche für diese Seite (BMF, Statistik Austria, Budgetdienst des Parlaments, Websuche) nennt keine geprüfte Veröffentlichung
eine solche Gesamtzahl, und sie hängt davon ab, was man mitzählt: Steuern im engeren Sinn, Gebühren, Beiträge,
Umlagen, jede Landes- oder Gemeindeabgabe einzeln oder je Art nur einmal. Die Zahl auf dieser Seite ist darum **nur die Zahl
der Zeilen dieser Liste**, nicht eine amtliche Zählung. Sie ist auch nicht vollständig: Landesrecht und Gemeindeabgaben
sind nur beispielhaft erfasst (je Abgabenart ein Landesgesetz, nicht alle neun), und Kammerumlagen, Fremdenverkehrsabgaben
und Beiträge gibt es in jedem Land und jeder Kammer in eigener Form.

## Wie die Liste aufgebaut ist

Die Liste folgt dem Aufbau, den das Gesetz selbst vorgibt. Das **Finanzausgleichsgesetz 2024** (FAG 2024) teilt die
Abgaben nach dem Berechtigten ein:

* **Ausschließliche Bundesabgaben** (§ 9 FAG 2024): Der Bund erhebt sie und behält den Ertrag, etwa Gebühren, Zölle, die
  Digitalsteuer und der Dienstgeberbeitrag.
* **Gemeinschaftliche Bundesabgaben** (§ 10 FAG 2024): Der Bund erhebt sie, der Ertrag wird zwischen Bund, Ländern und
  Gemeinden geteilt, etwa Einkommensteuer, Umsatzsteuer, Körperschaftsteuer und die meisten Verbrauchsteuern.
* **Ausschließliche Landes(Gemeinde)abgaben** (§ 16 FAG 2024), zum Beispiel Grundsteuer, Kommunalsteuer,
  Wohnbauförderungsbeitrag, Fremdenverkehrsabgaben, Hundeabgaben und Abgaben für das Parken in Kurzparkzonen. Manche
  davon sind Bundesgesetze (Grundsteuer, Kommunalsteuer), die meisten Landesgesetze.
* **Zuschlagsabgaben** (§ 15 FAG 2024): die Bundesautomaten- und VLT-Abgabe und die Zuschläge der Länder dazu.

Daneben stehen Beiträge der Sozialversicherung, Kammerumlagen und Pflichtbeiträge, die das FAG nicht regelt. Die Zeilen der
Liste sind in diese **Gruppen** geordnet:

1. Steuern vom Einkommen und Ertrag
2. Steuern vom Umsatz, Verkehr und Vermögen
3. Verbrauchsteuern und Umweltabgaben
4. Zölle
5. Gebühren, Verwaltungsabgaben und Beiträge des Bundes
6. Sozialversicherungsbeiträge und Lohnnebenkosten
7. Kammerumlagen und Pflichtbeiträge
8. Landesabgaben
9. Gemeindeabgaben
10. Abgeschaffte Abgaben

**Nicht aufgenommen** sind die Nebenansprüche (Säumniszuschläge, Zinsen, Verspätungszuschläge und Ähnliches, § 3 Abs 2 BAO; Ausnahme: der Verwaltungskostenbeitrag nach § 118 BAO, den das FAG 2024 ausdrücklich nennt),
Strafen, Prämien und Beihilfen sowie Entgelte, die keine Abgaben sind (etwa die Rezeptgebühr). Bei einzelnen
Zahlungen (Maut, Studienbeitrag, ORF-Beitrag) ist offen, ob sie eine „Abgabe“ im Sinn des Finanzverfassungsrechts sind; das
wurde nicht geprüft. Sie stehen drin, weil man sie zahlen muss, und die Zeile sagt das.

## „Im Modell“: was das heißt

In der Spalte **Im Modell** steht, ob das Projekt die Abgabe in Lean aufgeschrieben hat. Ein Link führt zur Seite des Gesetzes
unter [Inhalt](inhalt.html) mit allen Modulen und ihren wichtigsten Sätzen. Daneben steht der Name einer Definition oder eines
Satzes, an dem man das Modul erkennt (er steht in der genannten Datei). **Modelliert** heißt nur: Die Regeln der Abgabe
(oder ein Teil davon) sind in einem Modul erfasst und Sätze darüber bewiesen. Es heißt nicht, dass jede Bestimmung des Gesetzes
erfasst ist; was im Einzelnen fehlt, steht im Dateikopf des Moduls. **Nicht modelliert** heißt: Das Projekt hat dazu bisher
nichts; die Zeile zeigt trotzdem das Gesetz und den Link zum Text.

## Woher die Liste stammt

Die Liste ist **nicht aus dem Gedächtnis** geschrieben. Jede Zeile hat ein Gesetz mit Paragraph und Link zum Text im RIS,
das für diese Seite gelesen wurde, und eine Fundstelle dafür, dass die Abgabe in einer amtlichen Übersicht vorkommt: im
FAG 2024, im Verzeichnis der Abgabenarten und im Abgabenerfolg des Bundesministeriums für Finanzen (BMF) oder im Gesetz selbst.
Aus Ratgeberseiten und Presse stammt keine Zeile; sie dienten nur als Wegweiser zum Gesetz. Abgeschaffte Abgaben stehen nur
in der letzten Gruppe, und nur, wenn das RIS das Gesetz als aufgehoben ausweist oder (Erbschafts- und Schenkungssteuer) der
Verfassungsgerichtshof den Steuertatbestand aufgehoben hat; manche davon nennt das FAG 2024 noch.
Wo eine Zeile etwas **nicht** weiß (kein Satz, keine Erhebungsstelle), ist das Feld leer, statt zu raten.

Quellen im Einzelnen, Stand 7. Dezember 2026:

* Finanzausgleichsgesetz 2024, §§ 9, 10, 15, 16 und 17, RIS (CC BY 4.0).
* Bundesministerium für Finanzen: [Verzeichnis der Abgabenarten](https://www.bmf.gv.at/themen/steuern/steuern-von-a-bis-z/verzeichnis-der-abgabenarten.html)
  (Datei vom Juli 2024) und [Steuern von A bis Z](https://www.bmf.gv.at/themen/steuern/steuern-von-a-bis-z.html).
* Bundesministerium für Finanzen: [Abgabenerfolg Dezember 2024 (UG 16)](https://service.bmf.gv.at/budget/akthh/2024/202412_HTML_UG16_F.htm).
* Statistik Austria: [Steuereinnahmen](https://www.statistik.at/statistiken/volkswirtschaft-und-oeffentliche-finanzen/oeffentliche-finanzen/oeffentliche-finanzen/steuereinnahmen),
  als Wegweiser.
* Die Gesetze selbst im RIS (Paragraph und Link in jeder Zeile); das Paketsteuergesetz ist im Bundesgesetzblatt
  [BGBl. I Nr. 62/2026](https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2026_I_62/BGBLA_2026_I_62.html), Art 44, kundgemacht
  und steht auch im konsolidierten RIS.

Die Liste ist offen für Ergänzungen: Fehlt eine Abgabe oder stimmt ein Eintrag nicht, bitte als
[Issue](https://github.com/haraldschilly/austrian-law-lean/issues) melden.

## Die Liste

<!-- STEUERN_UEBERSICHT -->

<!-- STEUERN -->
