# Review: Bgld Mindestabstände und K-KFSchG

Grundlage: Normtexte (Stand 1. 1. 2027), Rechtssätze. Nichts gebaut, kein RIS.
B = AustrianLawLean/BgldMindestabstaende/Pflanzabstand.lean, K = AustrianLawLean/KrntKFSchG/Genehmigung.lean, F = AustrianLawLean/Fragen/FeldschutzBodenKulturflaechen.lean

## Klasse 1 (falsches Ergebnis)
1. K `kulturumwandlung` (`.kurzumtrieb j`), Satz `kurzumtrieb_31`: Umtriebszeit 31 gibt `nein`, also `genehmigungspflicht ja ja ja 10 (.kurzumtrieb 31) nein = nein`. Das Pflanzen ist aber jedenfalls Aufforstung (§ 2 Abs 2 lit a „Pflanzung, Saat“); lit b schränkt lit a nicht ein. Fix: `.kurzumtrieb _ => ja` (über 30 Jahre: lit a), Satz und Docstring anpassen.

## Klasse 2 (Prosa falsch oder überzogen)
2. B `## Befunde` „am folgenden Tag nicht mehr (`frist_nach`)“: `frist_nach` prüft den 3. 6. 2027, der Folgetag ist der 2. 6. Fix: Datum ⟨2027, 6, 2⟩.
3. F `frage_bgld_wein`: „Das gilt ohne Ausnahme nach § 3“ liest sich als „auch § 3 ändert nichts“; bei gleichem Eigentümer reichen aber auch 1,19 m. Fix: „… wäre es zu wenig, wenn keine Ausnahme nach § 3 oder § 6 vorliegt.“
4. F `frage_bgld_apfel`, `frage_bgld_wein` und B `## Befunde` „nur über § 3 zulässig“: § 6 fehlt (Schutz von Abhängen/Böschungen/Verkehrsanlagen, längs Forstflächen, Grenzbäume: Gesetz gilt nicht). Fix: § 6 nennen.
5. F `frage_ktn_sperre`: „Ja“ ohne Bedingung. § 7 ist nur die Sperre; die Vorschreibung verlangt nach § 6, dass die Genehmigung nicht rechtzeitig eingeholt wurde. Frage nennt keine Daten, die Antwort spricht aber vom 1. 12. 2026 und von 2020. Fix: Daten (1. 6. 2016) in die Frage; „Durch § 7 noch nicht gesperrt; Voraussetzung nach § 6 …“. Ebenso Docstring `zulaessigNach7` („ja = noch zulässig“ → „nicht durch § 7 gesperrt“).
6. B `kenntnisInFrist`, K `zulaessigNach7` samt Annahmen: genannt ist nur „die Hemmung vom 22. März bis 30. April 2020“; `behoerdenfrist` schlägt aber als Entscheidungsfrist (§ 2 Abs 1 Z 2 und Schlusssatz COVID-19-VwBG) zusätzlich bis zu 42 Tage auf (Sperre 2016: bis etwa 22. 8. 2026 `offen`). Weder § 7 K-KFSchG noch die Kenntnisfrist ist offenkundig eine Entscheidungsfrist. Fix: Zuschlag und Einordnung als Lesart nennen oder ohne den Zuschlag rechnen.
7. K `## Rechtsprechung`: Bezeichner `genehmigungEingeholt` gibt es nicht. Fix: `genehmigungFehlt`.
8. K `strafe_offen_bleibt`, Docstring: „ist die Genehmigungspflicht offen“; das Argument ist `genehmigungFehlt`. K `## Befunde`: „rechtzeitig genehmigt“; § 4 Abs 2 verlangt rechtzeitiges Einholen. Fix: Wortlaut angleichen.
9. B `ausnahme_beide_nein`, Docstring „(gleicher Eigentümer und keine Bewilligung)“ sagt das Gegenteil. Fix: „weder gleicher Eigentümer noch Bewilligung“.

## Klasse 3 (Grenze oder Lesart nicht ausgewiesen)
10. K `genehmigungspflicht`: „angrenzen“ (§ 2 Abs 1) bzw. Trennung nur durch Verkehrsfläche/Gewässer (Abs 4) ist keine Eingabe; eine 20 m entfernte, durch ein Baugrundstück getrennte Kulturfläche gibt `ja`. Abs 4 gilt trotzdem als „Modelliert“. Fix: Eingabe `angrenzendOderNurGetrennt`.
11. K `kulturumwandlung (.baumreihe ja) = nein`: Ausnahme steht nur in lit b; dass die Windschutzanlage auch keine Aufforstung (lit a) ist, ist eine Lesart. Fix: ausweisen oder `.offen`.
12. K `abstandM : Nat` in ganzen Metern: 30,4 m ist nicht eingebbar (Regel „kleinste Einheit“). Fix: Zentimeter, Sätze 3000/3001.
13. F `frage_ktn_christbaum`: „Ja“ ohne Vorbehalt § 3 (eine Wiese kann Alm sein). Fix: „wenn keine Ausnahme nach § 3“.
14. B `zaunFahrweg` verlangt `landw = ja`: ob „Umzäunungen nach Abs. 1“ nur Zäune neben landwirtschaftlich gewidmeten Grundstücken meint, ist offen. F `frage_bgld_zaun` „regelt dieses Gesetz den Zaun nicht“ nimmt Abs 2 (Fahrweg) nicht aus. Fix: Lesart nennen, Antwort „abseits von Fahrwegen“.
15. F `frage_bgld_zaun` fragt nach „genutzt“, § 5 Abs 1 sagt „gewidmet“ (anders als § 1 Abs 1 ohne Zusatz zur tatsächlichen Verwendung); B-Docstring sagt „gewidmet“. Fix: Lesart ausweisen.
16. B `verstoss .nichtGeregelt = offen`: ist das Nachbargrundstück nicht landwirtschaftlich, gibt es keinen Abstand „entgegen § 1“, trotzdem `auftrag … = offen`; bei § 6 gibt `verstossNachAusnahme` dagegen `nein`. Fix: vereinheitlichen oder Grund nennen.
17. B `mitAusnahme`: bei `gleicherEigentuemer = ja` und `grund = .offen` kommt `.offen`, obwohl § 3 Abs 1 jeden Mindestabstand erlässt (feststehend schlägt offen). Fix: Ausnahme vor `.offen` prüfen.

## Klasse 4
18. K Docstring `genehmigung` „(fünf Meter freizuhalten)“: „im allgemeinen“, 3 bis 30 m. K Kopf „§ 3 Abs lit a“. K Modultabelle „§§ 2 bis 10“ trotz nicht modellierter §§ 6, 8, 9. B Kopf »zu betrafen« ist Normtext, Hausstil „…“.

## Geprüft ohne Fund
Tabelle § 1 Abs 1 samt Höhengrenzen, Wein 200/201/halber Reihenabstand, 50 cm und 3 m, 30 m, 3 bis 30 m, 99/100 cm, Strafrahmen beider Länder.

## Erledigung

* 1: geändert, aber auf `offen` statt `ja`: lit b nennt Kurzumtrieb bis 30 Jahre; ob eine längere Umtriebszeit unter lit a fällt, ist eine Lesart.
* 2 bis 5, 7 bis 9, 12, 13, 17: behoben.
* 6: Der Zuschlag für Entscheidungsfristen ist in beiden Modulköpfen als nicht entschieden ausgewiesen; gerechnet wird weiter mit `offen` im verlängerten Bereich.
* 10: Angrenzen bzw. Trennung durch Verkehrsfläche oder Gewässer ist Teil der Eingabe `nachbarKulturflaeche` (Kopf und Docstring).
* 11, 14: als Lesart im Modulkopf ausgewiesen. 15: die Frage fragt nach „gewidmet“.
* 16: Das Ergebnis bleibt `offen`; der Docstring nennt den Grund (vorsichtige Lesart).
* 18: behoben; das Wortlautzitat »zu betrafen« bleibt, wie es im RIS steht.
