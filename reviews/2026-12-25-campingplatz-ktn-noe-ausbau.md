# Review: Campingplatzgesetze Kärnten und NÖ, Verfahren, Betrieb, Strafen, Ausstattung

Gegenstand: `AustrianLawLean/KtnCPG/{Verfahren,Betrieb,Strafen}.lean`, `AustrianLawLean/NOeCPG/{Verfahren,Strafen,Ausstattung}.lean`,
die Kopfänderungen in `KtnCPG/Bewilligung.lean` und `NOeCPG/Errichtung.lean` sowie `AustrianLawLean/Fragen/CampingplatzKtnNoe.lean`.
Stand 25. 12. 2026. Zuerst wurden Fragen und Grenztage allein aus den Gesetzestexten (auch den Vorfassungen) beantwortet, dann
verglichen. Ergebnisse zu 1, 3, 4, 5, 10 und 11 sind mit `#eval` nachgerechnet. Die VwGH-Abfrage zur Norm ‚CampingplatzG Krnt 1970‘
wurde wiederholt (18 Treffer); die wörtlichen Zitate (2011/06/0159, 93/06/0228, 89/04/0230, 1178/65) stimmen. Keine Rechtsauskunft.

Die Grenztage stimmen mit der eigenen Rechnung überein: Anzeige NÖ (Beginn 1. 6. 2026: 20. 4.), Übergang 1. 1. 2026, § 10 K-CPG
(Wochenende offen; Rechtskraft 29. 2. 2024: 28. 2. 2026, offen bis Montag), Art II LGBl 68/2020 (1./2. 11. 2020).

## Klasse 1: falsches Ergebnis

### 1. Betrieb „ja“, obwohl die Bewilligung nach § 10 Abs 1 erloschen ist
`KtnCPG.Verfahren.betriebNach`, `betriebAufnehmbar`, `betrieb_haengt_nicht_an_anzeige`, Befund „Betrieb ohne Anzeige“,
`frage_ktn_aufsperren`. § 10 Abs 1 macht die Bewilligung unwirksam, wenn die Fertigstellung nicht binnen zwei Jahren ab Rechtskraft
**angezeigt** wird. Gegenbeispiel: Rechtskraft 4. 3. 2020, fertig 2021, nie angezeigt, Aufsperren 1. 7. 2026:
`anzeigeInFrist … = .nein`, aber `betriebNach { fertig := true, entspricht := .ja, angezeigt := false } = .ja`. Der Platz wäre ohne
Bewilligung betrieben und nach § 15 Abs 2 zu sperren. Die Antwort zur Frage nennt nur die Strafe nach lit d.
Vorschlag: Wirksamkeit der Bewilligung als Eingabe (oder Rechtskraft, Anzeigetag und Stichtag, verbunden mit `anzeigeInFrist`); den
Unabhängigkeitssatz auf „bei wirksamer Bewilligung“ einschränken; Frage und Befund um § 10 Abs 1 ergänzen.

## Klasse 2: Modell oder Prosa weiter oder enger als das Gesetz

### 2. „Anders als in Kärnten gibt es eine Untergrenze und eine Ersatzfreiheitsstrafe“
`NOeCPG.Strafen`, Befund „Mindeststrafe 220 Euro“. Die Ersatzfreiheitsstrafe gibt es auch in Kärnten: Nach § 16 Abs 1 VStG ist zu
jeder Geldstrafe eine festzusetzen, ohne besondere Anordnung bis zu zwei Wochen (Abs 2). Vorschlag: nur die Untergrenze als
Unterschied nennen.

### 3. Überprüfung nach Kontrollen 2018 bis 2020 ist nicht offen
`KtnCPG.Betrieb.pruefIntervall`, `intervall_faelle`. Bei letzter Überprüfung 2018, 2019 oder 2020 war die Dreijahresfrist am
1. 8. 2020 noch nicht abgelaufen; seither sagt § 14 Abs 1 „alle fünf Jahre“. `pruefIntervall 2018 = offen 2021 2023`, obwohl 2023
folgt. Auch der Befund „Für Überprüfungen, die ab 1. August 2020 anstehen, gelten fünf Jahre“ widerspricht dem Code. Vorschlag:
`.bis (letzte + 5)` ab 2018; offen höchstens für 2017. Wer die Spanne halten will, muss die Gegenlesart benennen und den Befund ändern.

### 4. Gefahr ohne „Beanstandung“ ergibt „keine Maßnahme“
`KtnCPG.Betrieb.massnahme`, `massnahme_faelle`.
`massnahme { bewilligt := true, beanstandung := false, gefahr := true, auftragVersaeumt := false } = .keine`. Ein Mangel, der
Sicherheit und Gesundheit gefährden kann, ist stets ein Grund zur Beanstandung; § 14 Abs 2 Satz 2 verlangt die Sperre. Der Satz
schreibt das falsche Ergebnis fest. Dazu: Bei `auftragVersaeumt` ohne Beanstandung liefert die Funktion `auftragUndSperre`, Satz 3
ordnet aber nur die Sperre an. Vorschlag: `gefahr` allein führt zur Sperre; eigener Ausgang `sperre`.

### 5. Sperre von Abstellplätzen hängt an „ist ein Campingplatz“, ohne Stichtag
`KtnCPG.Strafen.sperreOhneErlaubnis`. Die Funktion steht für beide Fälle des § 15 Abs 2 Satz 1. Ein Stellplatz für Wohnmobile, der
kein Campingplatz ist (VwGH 2011/06/0159), aber ein Abstellplatz nach § 1 Abs 6, ergibt ohne Anzeige
`sperreOhneErlaubnis .nein true false = .nein`, obwohl er zu sperren ist. Außerdem fehlen der Geltungsbeginn 1. 8. 2020 und die
Dreimonatsfrist des Art II Abs 2 (ein Altplatz ist im September 2020 noch nicht säumig). Vorschlag: `Platzart` und Stichtag als
Eingaben; die Vorfrage je Platzart.

### 6. Altbestand NÖ: Betrieb ohne „Feststellung nach § 4“ stets strafbar
`NOeCPG.Verfahren.betriebStrafbar`, `NOeCPG.Strafen.strafbar .betriebVorFeststellung`. Ein nach LGBl 5750-0 errichteter Platz hatte
keine Feststellung nach § 4 dieses Gesetzes, und § 12 verlangt keine nachträgliche (nur Anpassung). Das Modell gibt `true`. Ob § 11
Abs 1 Z 2 solche Plätze erfasst, sagt der Text nicht. Vorschlag: Altbestand als Eingabe, Ergebnis dort offen.

### 7. Mindeststrafe ohne § 20 VStG
`NOeCPG.Strafen.strafeZulaessig`. `strafeZulaessig 110 1 = false`; nach § 20 VStG darf die Mindeststrafe bis zur Hälfte
unterschritten werden (beträchtliches Überwiegen der Milderungsgründe, Jugendliche). § 20 steht auch nicht unter „Nicht modelliert“.
Vorschlag: Untergrenze 110 mit Eingabe für § 20, oder den Namen und Docstring auf den Regelrahmen beschränken.

### 8. Platzordnung „genügt“ schon mit den Mindestpunkten
`KtnCPG.Betrieb.vollstaendig`, `platzordnung_vollstaendig_gdw`. § 13 Abs 2 verlangt die „notwendigen Benützungsbedingungen“; die
Aufzählung steht unter „jedenfalls“, Abs 3 verlangt die „notwendigen Informationen“. Die Mindestpunkte sind notwendig, nicht
hinreichend. Vorschlag: `.nein` bei Lücke, sonst `.offen`, oder umbenennen (`mindestinhaltVorhanden`).

### 9. § 3 Abs 2 NÖ CPG verweist ins Leere; die Antwort zur Anzeige ist zu weit
`NOeCPG.Verfahren` („Nicht modelliert“), `frage_noe_anzeige`. Der Kopf beschreibt „§ 15 Abs 3 bis 7 NÖ BauO 2014 sinngemäß: Prüfung,
Untersagung, Fristen“. Der heute geltende § 15 NÖ BauO 2014 (`LNO40085453`, Vorhaben im vereinfachten Verfahren) hat keine Absätze;
die gemeinten Abs 3 bis 7 standen in der früheren Fassung (`LNO40012729`, gelesen zum 1. 1. 2016). Kandidat für einen Fehler im
Gesetzestext: vor Seite und Issue Fassungsgeschichte und Übergangsrecht prüfen, im Modulkopf jedenfalls nennen.
`frage_noe_anzeige` beweist nur die Frist, die Antwort sagt aber „Reicht das? Ja“: Plan und Beschreibung, Untersagung (§ 11 Abs 1 Z 1)
und weitere Bewilligungen (§ 1 Abs 2) sind nicht geprüft. Vorschlag: „Die Frist ist gewahrt.“

## Klasse 3: kleinere Ungenauigkeiten

10. `KtnCPG.Verfahren.rechnerischesEnde`: Die Verlängerung wird ab Rechtskraft gerechnet. Rechtskraft 29. 2. 2024, eine
    Verlängerung: Ende 29. 2. 2028 (`.ja`); wird die erste Frist (Ende 28. 2. 2026) verlängert, ist es der 28. 2. 2028. Den 29. 2.
    offen lassen oder die Lesart nennen.
11. `NOeCPG.Strafen.beseitigungZ2`, `paragraf10Sinngemaess`: Ein Fristende am freien Tag gilt hier still als unverschoben
    (`beseitigungZ2 ⟨2026,3,6⟩ ⟨2027,3,7⟩ false = true`, der 6. 3. 2027 ist ein Samstag). Die anderen Module lassen das offen.
12. `NOeCPG.Verfahren.behoerde`: rechnet nach Stichtag. In am 1. 1. 2026 anhängigen Verfahren gilt altes Recht (§ 12 Abs 3 Satz 2),
    also auch die Berufung; `behoerde ⟨2026,3,1⟩` sagt das nicht.
13. `NOeCPG.Ausstattung.brandschutzErfuellt`: „erforderlich“ und „notwendig“ (§ 8) sind Wertungen, kein `Bool`.
14. `KtnCPG.Verfahren`, Befund „Ein ungeeigneter Standort steht fest, ein geeigneter nie“: `standort_muster` beweist `.ja` für den
    Standort. Gemeint ist die Bewilligung.
15. `frage_ktn_abstellplatz`: Ob ein Stromanschluss allein die „anderen infrastrukturellen Leistungen“ (Mehrzahl) erfüllt, sagt
    der Text nicht; `musterFlaeche` setzt das als erfüllt. In der Antwort als Annahme nennen.
16. Prüfblatt: §§ 4 und 5 K-CPG sind nicht „ohne Wirkung“. Sie entscheiden über die Bewilligung (§ 8) und den Verstoß nach § 12
    Abs 3; im Modell ist das ein einziges `Bool` (`einrichtungenVorgesehen`). Nachgelesen wurden außerdem § 16 K-CPG, §§ 1 und 13
    NÖ CPG (Einordnung nachvollziehbar).

## Klasse 4: Stil

17. `KtnCPG.Verfahren.eigentumsnachweisNoetig` ist konstant `true`, ohne Satz und von `ansuchenVollstaendig` nicht benutzt.
18. `NOeCPG.Ausstattung`, „Nicht modelliert“: Die Teilung der Duschen ist gar nicht modelliert, nicht nur bei ungerader Zahl.

## Erledigung

| Nr | Was geschehen ist |
|---|---|
| 1 | `KtnCPG.Verfahren.betriebAufnehmbar` nimmt die Wirksamkeit der Bewilligung als Eingabe; `betrieb_nach_fristablauf` zeigt den Gegenfall; Befund und `frage_ktn_aufsperren` nennen § 10 Abs 1. |
| 2 | Befund nennt nur noch die Untergrenze. |
| 3 | `KtnCPG.Betrieb.pruefIntervall`: ab 2018 fünf Jahre, offen nur 2017; Befund und Annahme angepasst. |
| 4 | `massnahme`: Gefahr allein sperrt; neuer Ausgang `sperre` für den versäumten Auftrag ohne Beanstandung. |
| 5 | `sperreOhneErlaubnis` mit Platzart, Stichtag und Altbestand. |
| 6 | `betriebStrafbar` und `strafbar` geben beim Altbestand ohne Feststellung `offen`; Lesart im Kopf. |
| 7 | `strafeImRahmen` mit § 20 VStG (110 Euro bei außerordentlicher Milderung oder Jugendlichen), Wortlaut im Kopf. |
| 8 | Umbenannt in `mindestinhaltVorhanden`; Docstring und Annahme: notwendig, nicht hinreichend. |
| 9 | Der Kopf von `NOeCPG.Verfahren` nennt, dass der heutige § 15 NÖ BauO 2014 keine Absätze hat (nachgelesen). Ob eine ältere Fassung nach Übergangsrecht weiter gilt, ist nicht geprüft; darum keine Fehlerseite. `frage_noe_anzeige` antwortet nur zur Frist. |
| 10 | Schalttag: beide Rechnungen, dazwischen `offen` (`frist_schalttag`). |
| 11 | `beseitigungZ2`, `paragraf10Sinngemaess` über `fristVorbei`: am freien Tag `offen`. |
| 12 | `behoerde` mit Eingabe `altverfahren`. |
| 13 | `brandschutzErfuellt` mit `Wertung`. |
| 14 | Befundtitel berichtigt. |
| 15 | Annahme in der Antwort genannt. |
| 16 | Prüfblatt berichtigt. |
| 17 | `eigentumsnachweisNoetig` entfernt. |
| 18 | „Nicht modelliert“ berichtigt. |

## Nachtrag aus dem Gate (25. 12. 2026)

* `KtnCPG.Verfahren`: §§ 7, 9, 10 Abs 2 und 11 nehmen jetzt einen Stichtag und sagen vor dem 1. Oktober 2011 nichts (`vor_2011`).
* `NOeCPG.Verfahren.anzeigeRechtzeitig`: Die zurückberechnete Frist rückte nach hinten. Jetzt `ja` bis zum letzten Werktag davor,
  `offen` bis zum rechnerischen Tag, danach `nein`.
* Tage vor 2000 und vor der Rechtskraft bzw. dem Inkrafttreten ergeben `offen`.
* In `stand/` fehlten zitierte ältere Fassungen, § 0 und Anlage 1 des K-CPG und § 20 VStG.
