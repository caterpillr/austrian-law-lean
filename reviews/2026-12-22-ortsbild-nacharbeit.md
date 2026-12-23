# Semantische Prüfung: Ortsbildschutz Tirol, Salzburg, Steiermark, Kärnten (Nacharbeit), 22. 12. 2026

Gegenstand: `AustrianLawLean/{TirOBG,SbgOBG,StmkOBG,KtnOBG}/`, `AustrianLawLean/Ortsbild/`, `AustrianLawLean/Fragen/Ortsbild.lean`.
Geprüft gegen die Gesetzestexte (Fassung 16. 12. 2026) und die abgefragten Rechtssätze, dazu wenige Nachfragen im RIS zur
Judikatur (Salzburg §§ 6, 8, 9, 10; Tirol § 18 SOG 2003). Kein Lean-Build; Gegenbeispiele sind am Code nachgelesen. Das
Wortlaut-Werkzeug `tools/zitate.py` meldet für die acht Gesetzesmodule OK.

Klasse 1 (verdrehte Ungleichung oder Rundung): kein Fund.

## Klasse 2: Widerspruch zwischen Text und Modell oder Prosa

**2.1 `StmkOBG/Strafen.lean`, Befund zu `abbruch_nicht_aufgezaehlt`.** Der Befund legt nahe, das Abbrechen eines geschützten
Gebäudes sei nach diesem Gesetz nicht strafbar (‚keine Frage dieses Gesetzes‘). Abbrechen verletzt aber die Erhaltungspflicht
des § 3 Abs 1, und § 3 Abs 1 steht in § 18 Abs 1 (bis 7 267 Euro; so auch `hoechststrafe .p3Abs1`). Zudem ordnet § 8 Abs 2
Satz 2 die Wiedererrichtung an, und § 8 Abs 2 ist ebenfalls aufgezählt. Dass § 3 Abs 3 fehlt, sagt nichts über den Abbruch.

**2.2 `TirOBG/Bewilligung.lean`, `Sachverhalt.baubewilligungSchonErteilt` (`nach5`, `nach17`).** Ein Feld steht für zwei
Übergangsregeln mit verschiedenen Stichtagen: § 45 Abs 4 (nur § 5; nur Baubewilligung; bei Erklärung oder Mitteilung) und
Abs 5 (nur §§ 17, 18; Bau- oder Straßenbaubewilligung; bei Verordnung oder Entwurf). Gegenbeispiel: Gebäude 2022 erklärt,
Baubewilligung 2023, Schutzzone 2024. § 17 Abs 1 ist nach Abs 5 nicht anzuwenden, § 5 (über § 17 Abs 2) aber schon. Das Modell
schaltet mit `true` beide ab und gibt `.keine`. Auch eine bloße Straßenbaubewilligung schaltet § 5 ab, was Abs 4 nicht vorsieht.
Vorschlag: zwei Felder.

**2.3 `KtnOBG/Strafen.lean`, `fahrzeugAbfall`, `ausschlachten_genuegt`.** Der Rechtssatz (KLVwG-2706/4/2015) sagt ‚nur mit einem
objektiv unwirtschaftlichen Aufwand wieder fahrbereit gemacht – also nicht durch Behebung eines möglicherweise nur geringen
Defekts – oder einzelne Teile davon für andere Fahrzeuge verwendet werden können‘. Das ‚nur‘ begrenzt, was mit dem Fahrzeug
noch möglich ist. Das Modell macht die Teileverwertbarkeit für sich hinreichend, und der Doc-Kommentar des Satzes behauptet
‚Abfall, auch wenn die Instandsetzung nicht unwirtschaftlich wäre‘. Das steht gegen den Einschub des Rechtssatzes: Fast jedes
Fahrzeug mit kleinem Defekt hat verwertbare Teile. Der Einschub fehlt auch in der Wiedergabe im Kopf. Vorschlag: Eingabe ‚nur
noch als Teilespender verwendbar‘ und den Zusatz streichen.

**2.4 `StmkOBG/Bewilligung.lean`, `folge`.** § 8 Abs 2 Satz 2 verlangt die Wiedererrichtung für ‚ohne Bewilligung **oder
Auftrag**‘ abgebrochene Gebäude. Ein Auftrag (vgl. § 3 Abs 3 Satz 3, Abbruchauftrag nach § 39 Abs 4 BauG) ist keine Eingabe:
Wer auf Auftrag abbricht und keine nachträgliche Bewilligung erhält, bekommt `.wiederErrichten`. Der Abbruchauftrag fehlt auch
bei `verfahren` und unter ‚Nicht modelliert‘.

**2.5 `Fragen/Ortsbild.lean`, `salzburg_nachtraegliche_bewilligung_offen`.** Die Antwort lautet ‚Offen‘, der Satz beweist
`= .dauert`, also das bestimmte Ergebnis ‚keine Frist läuft‘; die Bewilligung kommt im Satz gar nicht vor. Name und Antwort
behaupten etwas anderes als der Satz. Die Lesart ist damit im Code entschieden. Vorschlag: Eingabe
`bewilligungBeendet : Wertung` mit offenem Ausgang, oder Frage und Name auf ‚im Modell dauert es an, solange keine Beseitigung
angegeben ist‘ ändern. Rechtsprechung zu nachträglicher Bewilligung in Salzburg wurde in den Treffern nicht gefunden.

**2.6 `TirOBG/Strafen.lean`, `verstoesseOhneBewilligung`.** Bei `verfahren s = .offen` (gesetzlich vorgeschriebene Bezeichnung)
ist das Ergebnis die leere Liste, also dasselbe wie ‚kein Verstoß‘. ‚Offen‘ wird so zu ‚straflos‘. Vorschlag: eigener Ausgang.

## Klasse 3: überzogene Behauptung, fehlender Fall

**3.1 `SbgOBG/Bewilligung.lean`, `darfAnbringen`; `salzburg_nach_zwei_monaten`.** Die Funktion kennt das Ortsbildschutzgebiet
nicht. Dort braucht die Ankündigung nach § 15 Abs 4 eine Bewilligung, und Schweigen der Behörde berechtigt nicht; die Funktion
gibt trotzdem `.ja`. Auch die Frage nennt die Annahme ‚außerhalb eines Schutzgebiets, keine Anlage, nicht baubewilligungspflichtig,
keine Ausnahme‘ nicht.

**3.2 `SbgOBG/Bewilligung.lean`, `zuUntersagen`, `anlageBewilligen`.** Beide geben den Maßstab der §§ 5 und 6 (stören,
verunstalten). Im Schutzgebiet gilt nach § 15 Abs 4 der strengere (nicht beeinträchtigen, Wahrnehmbarkeit nicht erheblich
vermindern), ausdrücklich auch für Ankündigungsanlagen. `anlageBewilligen .nein .nein = .ja` gilt dort also nicht. Der Maßstab
fehlt auch unter ‚Nicht modelliert‘.

**3.3 `Ortsbild/Anzeige.lean`, `darfBeginnen` (damit `darfAnbringen`, `darfAufstellen`, `darfEinfriedung`).** Zustimmung oder
Feststellung ist ein `Bool` ohne Tag: `.ja` an jedem Tag, auch vor der Zustimmung und vor der Anzeige
(`darfAnbringen ⟨2027,1,4⟩ none true false ⟨2027,1,1⟩ = .ja`). Vorschlag: `Option Datum` und vor dem Einlangen `.nein`.

**3.4 `KtnOBG/Bewilligung.lean`, `darfAufstellen`.** Nach § 5 Abs 3 bestimmt eine Verordnung, ob und wo Plakatständer überhaupt
zulässig sind (§ 15 Abs 1 lit g). Die Funktion heißt ‚darf‘ und gibt nach zwei Wochen `.ja`, ohne diese Eingabe; ‚§ 5
(anzeigepflichtige Maßnahmen)‘ unter ‚Nicht modelliert‘ deckt das Verbot nicht erkennbar.

**3.5 `SbgOBG/Strafen.lean`, Befund und `auflage_verjaehrt_trotz_zustand`.** ‚Für Z 6 und 7 gilt das nicht‘ liest § 37 Abs 3
im Umkehrschluss. Wer einem Beseitigungsauftrag nicht folgt (Z 7), kann ein andauerndes Verhalten setzen; dafür braucht es
§ 37 Abs 3 nicht. Der Satz beweist nur: Ist ein Tatende angegeben, läuft ab dort die Frist. ‚Trotz Zustand‘ und ‚obwohl nichts
beseitigt ist‘ sind zu weit (Rechtsprechung zum Dauerdelikt hier nicht geprüft).

**3.6 `KtnOBG/Strafen.lean`, Befund ‚Ohne Beseitigung und ohne Bewilligung verjährt nichts‘.** § 15 Abs 4 gilt nur für die
unzulässige Herstellung oder Durchführung. `pruefeVerjaehrung` hat (anders als in Salzburg) keine Eingabe `Verstoss`; die
Einschränkung steht nur unter ‚Nicht modelliert‘, nicht im Befund.

**3.7 `KtnOBG/Bewilligung.lean`, Befund ‚Ausnahmen von der Bewilligung sind keine Freiheit‘.** Als Allsatz falsch:
`verfahren true .fahne = .keine` und ebenso `.aufBewilligterWerbeanlage`. Bewiesen ist nur der Plakatständer.

**3.8 `Fragen/Ortsbild.lean`, `kaernten_nachtraegliche_bewilligung`.** Die Frage sagt ‚seither nicht verfolgt‘, der Satz setzt
`handlungen = []` (nie verfolgt). Mit einer Verfolgungshandlung vor dem 1. 3. 2027 ergibt das Modell
`handlungWaehrendDauer`, nicht ‚Nein‘. Vorschlag: ‚nie verfolgt‘.

**3.9 `StmkOBG/Bewilligung.lean`, `verfahren`.** (a) `.andereVeraenderung` bei `geschuetzt = false` ergibt
`.gestaltungsregel`. § 7 Abs 1 erfasst nur Wiederaufbau, Verbauung, Zu- und Umbau (und der Konstruktor ist als Veränderung eines
geschützten Gebäudes beschrieben); ein Anstrich eines ungeschützten Hauses fiele sonst unter § 7. (b)
`.instandsetzungVerbesserung` ergibt `.bewilligung` auch bei `geschuetzt = false`, obwohl § 3 Abs 2 mit ‚des Gebäudes (Abs. 1)‘
auf zu erhaltende Gebäude zielt. Das ist eine Lesart, die weder genannt noch offen gehalten ist.

**3.10 `Fragen/Ortsbild.lean`, `tirol_im_bauverfahren`.** Antwort ‚Die Prüfung läuft im Bauverfahren mit‘, bewiesen nur
`≠ .bewilligung` (das erfüllte auch `.keine`). Vorschlag: `= .imBauverfahren`.

## Klasse 4: kleinere Unschärfen

* `Ortsbild/Anzeige.lean`, `darfBeginnen`: Liegt `untersagtAm` im Verschiebungsfenster, ist das Ergebnis `.offen` auch für
  `heute ≤ frueh`, wo ‚nein‘ feststeht. Ebenso `darfAnbringen` (Veranstaltung, `some _`): `.offen` auch vor der Anzeige.
* Sätze, die nur eine Definition entfalten, ohne Kennzeichnung: `TirOBG.Bewilligung.ausweichregel`,
  `ohne_wesentliche_wahrung_nein`, `SbgOBG…erteilte_bewilligung_ohne_pflicht_ersetzt_nicht` (`rfl`),
  `KtnOBG…gemeinwohl_schliesst_untersagung_aus`, `ausschlachten_genuegt`, `ersatz_hoechstens_fuenf`. Mehrere davon und auch
  als ‚Ausgewiesen‘ gekennzeichnete stehen als Schlüsselsatz im Befund oder in der Modultabelle.
* `zone_nimmt_nichts_weg`: bewiesen ist nur `≠ .keine`; ‚so gilt das innerhalb erst recht‘ sagt mehr (`.verboten` bliebe auch
  bei einem Wechsel zu `.offen` erfüllt). Am Code bleibt `.verboten` zwar erhalten, der Satz sagt es aber nicht.
* `TirOBG/Bewilligung.lean`: § 23a und § 5 Abs 3 (Entscheidungsfrist mit Genehmigungsfiktion für Solaranlagen bis 11 kW) fehlen
  unter ‚Nicht modelliert‘. Beim Feld `baubewilligungErforderlich` fehlt ‚im eigenen Wirkungsbereich der Gemeinde‘ (§ 23 Abs 1).
* `SbgOBG/Bewilligung.lean`, `einzelbewilligungNoetig`: ‚öffentliches Funknetz‘ im Doc-Kommentar; § 10 Abs 1 sagt ‚im
  öffentlichen Interesse betriebenes‘ Funknetz. Die unmögliche Eingabe Ortsbildschutzgebiet und Altstadt-Ausnahme zugleich
  (§ 11 Abs 1) wird nicht abgefangen.
* `SbgOBG/Bewilligung.lean`, Befund zu Ra 2018/06/0055: Der Rechtssatz betrifft die Bewilligung einer nicht zuständigen Behörde
  zur Anzeigepflicht des § 4; ‚ändert nichts‘ ohne diesen Zusatz folgt aus dem Wortlaut des § 9 Abs 1 Z 5, nicht aus ihm.
* `SbgOBG/Strafen.lean`: Zu 91/06/0140 steht ‚handelt grob fahrlässig‘; der Rechtssatz sagt, das Verhalten ‚kann‘ als grobe
  Fahrlässigkeit gewertet werden. ‚Für frühere Taten gelten andere Beträge‘ ist an den gelesenen Texten nicht belegt
  (‚nicht geprüft‘ wäre richtig).
* `StmkOBG/Bewilligung.lean`: `.unzulaessig` nennt im Doc-Kommentar nur § 3 Abs 3, wird aber auch für Veränderungen (§ 3 Abs 1
  und 2, Ra 2021/06/0232) ausgegeben. Zu `.gestaltungsregel` sagt § 7 nichts von einem Bauverfahren. Zum Rechtssatz fehlt, dass
  der VwGH die Photovoltaikanlage als Verbesserung nach Abs 2 einstuft (Rechtssatz ECLI:AT:VWGH:2022:RA2021060232.L04); ohne den
  Hinweis liegt `.andereVeraenderung` nahe.
* `KtnOBG/Bewilligung.lean`, `Ankuendigung.veranstaltungAmObjekt`: ‚ortsüblich‘ und ‚überwiegend örtliche Bedeutung‘
  (§ 4 Abs 3 lit b) fehlen in der Beschreibung des Konstruktors.

## Geprüft ohne Fund

Strafrahmen aller vier Länder und Zuordnung der Ziffern und Buchstaben; Fristlängen (zwei Monate, zwei und vier Wochen, eine
Woche, fünf Jahre); Grenzen 50 m und 300 m; § 37 Abs 3 Salzburg (Z 1 bis 5) und § 15 Abs 4 Kärnten (früheres Ereignis);
§ 7a Abs 3 Kärnten (Gemeinwohl); § 19 Abs 3 Tirol; § 3 Abs 2 Steiermark (Erteilung); Rechtssätze zu Ra 2019/06/0059,
89/06/0114, 93/06/0241 und Ra 2021/06/0232. Zu den Lesarten wurde in den gelesenen Rechtssätzen keine entgegenstehende
Rechtsprechung gefunden; die Suche ging nur über Rechtssätze, nicht über Entscheidungstexte.

Keine Rechtsauskunft.

## Erledigung

| Fund | Was geschah |
|---|---|
| 2.1 | Befund in `StmkOBG/Strafen.lean` neu: Abbruch verletzt § 3 Abs 1, der aufgezählt ist. |
| 2.2 | Zwei Felder `baubewilligungVorErklaerung` (§ 45 Abs 4, nur § 5) und `baubewilligungVorZone` (§ 45 Abs 5, §§ 17, 18). |
| 2.3 | `fahrzeugAbfall` hat eine Eingabe für den ganzen »nur«-Fall des Rechtssatzes, sonst `offen`; `ausschlachten_genuegt` entfernt; Einschub im Kopf ergänzt. |
| 2.4 | `folge` hat die Eingabe `aufAuftrag`; Abbruch auf Auftrag ist `offen`; Abbruchauftrag unter „Nicht modelliert“. |
| 2.5 | Der Satz zeigt jetzt, dass die beiden Lesarten verschieden ausgehen. |
| 2.6 | `verstoesseOhneBewilligung` liefert `none`, wenn die Bewilligungspflicht offen ist. |
| 3.1 | `darfAnbringen` hat die Eingabe Ortsbildschutzgebiet; die Frage nennt ihre Annahmen. |
| 3.2 | `bewilligenImSchutzgebiet` mit dem Maßstab des § 15 Abs 4. |
| 3.3 | Freigabe und Zustimmung sind ein Datum; vor diesem Tag kein `ja`. |
| 3.4 | `darfAufstellen` hat die Eingabe zur Verordnung nach § 5 Abs 3. |
| 3.5, 3.6, 3.7 | Befunde eingeschränkt, Satz `bescheid_ab_tatende` umbenannt. |
| 3.8 | ‚nie verfolgt‘. |
| 3.9 | Ungeschützte Gebäude: sonstige Veränderung ohne Anforderung, Instandsetzung `offen`. |
| 3.10 | Satz beweist `= .imBauverfahren`. |
| Klasse 4 | Fristfenster der Untersagung, Kennzeichnung ausgewiesener Sätze, „Nicht modelliert“ und Doc-Kommentare nachgezogen; `zone_nimmt_nichts_weg` um das Verbot verstärkt. Offen gelassen: die unmögliche Eingabe Schutzgebiet und Altstadt-Ausnahme wird nur benannt. |
