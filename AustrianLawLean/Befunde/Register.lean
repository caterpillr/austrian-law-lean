import AustrianLawLean.Grundlagen.Befund
import AustrianLawLean.Grundlagen.Stufenbau
import AustrianLawLean.BStMG.Vignette
import AustrianLawLean.KSchG.Ruecktritt
import AustrianLawLean.ZustG.Zustellung
import AustrianLawLean.ZustG.Uebersendung
import AustrianLawLean.EPG.Begruendung
import AustrianLawLean.WerbeAbgG.Abgabe
import AustrianLawLean.WTBG.Disziplinar
import AustrianLawLean.PStG.Anzeige
import AustrianLawLean.BezugeG.Ruhebezug
import AustrianLawLean.ZustG.Empfaenger
import AustrianLawLean.StGB.Ersatzfreiheitsstrafe
import AustrianLawLean.AVG.Entscheidungsfrist
import AustrianLawLean.StGB.Erschwerungsgruende
import AustrianLawLean.ZustG.OeffentlicheBekanntmachung
import AustrianLawLean.StGB.Bewaehrungshilfe
import AustrianLawLean.ABGB.MuendelsichereLiegenschaften
import AustrianLawLean.ABGB.UnechterBesitz
import AustrianLawLean.ABGB.Uferbefestigung
import AustrianLawLean.ABGB.ErsitzungDreissigJahre
import AustrianLawLean.ABGB.BessererKaeufer
import AustrianLawLean.KSchG.Heimvertrag
import AustrianLawLean.EStG.Veranlagungsverfahren
import AustrianLawLean.EStG.Absetzbetraege
import AustrianLawLean.EStG.Belastung
import AustrianLawLean.EStG.LohnsteuerkarteVerweise
import AustrianLawLean.EStG.Gewinnfreibetrag
import AustrianLawLean.EStG.Pauschalierung
import AustrianLawLean.EStG.Einkunftsarten
import AustrianLawLean.EStG.Kapitalertraege
import AustrianLawLean.EStG.Tarifstellen
import AustrianLawLean.EStG.LohnsteuerBesondere

/-!
# Register der Befunde: bestehende Befunde der Bibliothek als Aussagen einer Befundart

Dieses Modul ist wie die Dateien unter `Fragen/` eine Anwendung: Es importiert Module, ändert keines und definiert keine Rechtsregel. Zu jedem Eintrag steht ein Satz in der Form der
jeweiligen Art aus `Grundlagen.Befund`, **bewiesen aus den Sätzen des Moduls, das den Befund trägt** (nicht neu gerechnet, wo das Modul schon einen Satz hat), und ein `Befund.Eintrag`
(Art, Titel, Normen mit Dokumentnummer, Modul, Name des belegenden Satzes, Meldung von Offenes Recht). Die Liste `register` hat 41 Einträge. Dass ein Eintrag „formal belegt“ ist, heißt wörtlich:
`belegte` enthält ihn zusammen mit dem Beweis seiner Aussage (`Grundlagen.Befund.BelegterEintrag`, `register_belegt`).

Dieses Modul zitiert keine Norm im Wortlaut; die Wortlaute stehen in den Köpfen der genannten Module (jeweils mit Dokumentnummer, hier in den Einträgen). Rechtsprechung: siehe dort.

## Was der Satz je Eintrag leistet und was nicht

Ein Satz, der nur einen vorhandenen Modulsatz umformt, ist im Docstring als *ausgewiesen* gekennzeichnet: Der Befund steckt im zitierten Modulsatz, der Satz hier ordnet ihn einer Art zu. Ein Befund über das Modell ist
kein Fehler des Gesetzes; wo ein Satz nur unter Annahmen des Moduls gilt (ein Werktagsbegriff, ein Kalender, eine Lesart der Übergangsregel), steht das beim Satz.

| Art | Titel (kurz) | Satz hier | gestützt auf | Offenes Recht |
|---|---|---|---|---|
| Mehrdeutigkeit | Vignette: „ab dem 1. Dezember 2026 […] berechtigen“ | `befund_vignette` | `BStMG.Vignette.lesarten_weichen_ab_gdw` | nein |
| Mehrdeutigkeit | KSchG § 3 Abs 1: „zwölf Monaten und 14 Tagen“ | `befund_kschg3` | `KSchG.Ruecktritt.reihenfolge_weicht_ab` | Befund 1 |
| Mehrdeutigkeit | ZustG § 26 Abs 2: Werktag mit oder ohne Samstag | `befund_zustg26` | `ZustG.Zustellung.zustellungOhneNachweis` | Befund 2 |
| Mehrdeutigkeit | ZustG § 10 Abs 1: Zustellfiktion bei Sonntag, Samstag, Feiertag | `befund_zustg10` | `ZustG.Uebersendung.ohne_avg33_gdw` | Befund 3 |
| Mehrdeutigkeit | PStG § 28: „folgender Werktag“ der Todesanzeige | `befund_pstg28` | `PStG.Anzeige.todesanzeige_freitag` | nein |
| Mehrdeutigkeit | BezG § 26: Untergrenze vor oder nach der Kürzung | `befund_bezg_lesart` | `BezugeG.Ruhebezug.lesarten_gehen_auseinander` | nein |
| Mehrdeutigkeit | ZustG § 13 Abs 1 und 3: angeordnete Person und Vertreter | `befund_zustg13` | `ZustG.Empfaenger.lesarten_weichen_ab_gdw` | Befund 4 |
| Mehrdeutigkeit | StGB § 19 Abs 3: Ersatzfreiheitsstrafe bei ungerader Zahl von Tagessätzen | `befund_stgb19` | `StGB.Ersatzfreiheitsstrafe.lesarten_weichen_ab_gdw` | Befund 5 |
| Mehrdeutigkeit | AVG § 73 Abs 3: Einlangenstag in der Entscheidungsfrist | `befund_avg73` | `AVG.Entscheidungsfrist.beispiel_juni_2026` | Befund 6 |
| Mehrdeutigkeit | StGB § 33 Abs 2: „vorsätzliche“ und die sonstige Gewalttat | `befund_stgb33` | `StGB.Erschwerungsgruende.lesarten_weichen_ab_gdw` | Befund 7 |
| Mehrdeutigkeit | ZustG § 25 Abs 1: öffentliche Bekanntmachung, Tag der Zustellung | `befund_zustg25` | `ZustG.OeffentlicheBekanntmachung.lesarten_weichen_ab` | Befund 8 |
| Mehrdeutigkeit | StGB § 50 Abs 2: „Z 1 bis 2“ mit oder ohne Z 2a (entschieden) | `befund_stgb50` | `StGB.Bewaehrungshilfe.lesarten_weichen_ab_gdw` | Befund 9 |
| Mehrdeutigkeit | ABGB § 219 Abs 1: „oder“ der Ausschlussgründe, alternativ oder kumulativ | `befund_abgb219` | `ABGB.MuendelsichereLiegenschaften.lesarten_weichen_ab_gdw` | Befund 10 |
| Mehrdeutigkeit | ABGB § 345: Eindringen, heimliches Einschleichen, Verwandeln | `befund_abgb345` | `ABGB.UnechterBesitz.lesarten_weichen_ab_gdw` | Befund 11 |
| Mehrdeutigkeit | ABGB § 413: „Überhaupt“ und die Uferbefestigung (entschieden) | `befund_abgb413` | `ABGB.Uferbefestigung.lesarten_weichen_ab_gdw` | Befund 12 |
| Mehrdeutigkeit | ABGB § 1468: „und“ und „oder wenn“ der dreißigjährigen Ersitzung | `befund_abgb1468` | `ABGB.ErsitzungDreissigJahre.lesarten_weichen_ab_gdw` | Befund 13 |
| Mehrdeutigkeit | ABGB § 1084 Satz 2: „bey dem Kaufe auf die Probe angenommene Zeitraum“ seit der Neufassung des § 1082 | `befund_abgb1084` | `ABGB.BessererKaeufer.lesarten_zeit_weichen_ab_gdw` | Befund 14 |
| Mehrdeutigkeit | KSchG § 27g Abs 1: Kaution bei Sozialhilfe, 300 Euro anstelle oder zusätzlich zum Monatsentgelt | `befund_kschg27g` | `KSchG.Heimvertrag.lesarten_kaution_weichen_ab_gdw` | Befund 15 |
| Mehrdeutigkeit | EStG § 45 Abs 1: 300-Euro-Grenze vor oder nach dem Abrunden | `befund_estg45` | `EStG.Veranlagungsverfahren.vorauszahlung_lesarten_weichen_ab_gdw` | Befund 16 |
| Mehrdeutigkeit | EStG § 33 Abs 7 lit b: Partnergrenze bei mehreren Kindern | `befund_estg33abs7` | `EStG.Absetzbetraege.kindermehr_partner_lesarten_weichen_ab_gdw` | Befund 17 |
| Mehrdeutigkeit | EStG § 35 Abs 1: Pflegegeld einer anderen Person | `befund_estg35` | `EStG.Belastung.freibetrag_lesarten_weichen_ab_gdw` | Befund 18 |
| Toter Verweis | EStG § 10 Abs 5: „Abs. 7 Z 2“ | `befund_estg10` | `EStG.LohnsteuerkarteVerweise.verweis_teilweise_leer` | Befund 19 |
| Mehrdeutigkeit | EStG § 11 Abs 1 Z 2: angebrochene Monate | `befund_estg11` | `EStG.Gewinnfreibetrag.ifb_monate_lesarten_weichen_ab_gdw` | Befund 20 |
| Mehrdeutigkeit | EStG § 17 Abs 3a Z 5: Gleichstand im Mischbetrieb | `befund_estg17` | `EStG.Pauschalierung.mischbetrieb_lesarten_weichen_ab_gdw` | Befund 21 |
| Mehrdeutigkeit | EStG § 22 Z 1 lit a: Stipendien, Freigrenze oder Freibetrag | `befund_estg22` | `EStG.Einkunftsarten.stipendium_lesarten_weichen_ab_gdw` | Befund 22 |
| Mehrdeutigkeit | EStG § 27 Abs 7: Deckel von 15 000 Euro | `befund_estg27` | `EStG.Kapitalertraege.mifi_lesarten_weichen_ab_gdw` | Befund 23 |
| Mehrdeutigkeit | EStG § 33a: Restvolumen der kalten Progression | `befund_estg33a` | `EStG.Tarifstellen.restVolumen_lesarten_weichen_ab_gdw` | Befund 24 |
| Toter Verweis | EStG § 54 Abs 2: Umrechnung in § 66 Abs 1 | `befund_estg54` | `EStG.LohnsteuerkarteVerweise.verweis_teilweise_leer` | Befund 25 |
| Toter Verweis | EStG § 49 Abs 1: § 48 Abs 3 | `befund_estg49` | `EStG.LohnsteuerkarteVerweise.verweis_teilweise_leer` | Befund 26 |
| Toter Verweis | EStG § 57 Abs 4: § 62 Abs 1 | `befund_estg57` | `EStG.LohnsteuerkarteVerweise.verweis_teilweise_leer` | Befund 27 |
| Toter Verweis | EStG § 58: § 57 Abs 4 BAO | `befund_estg58` | `EStG.LohnsteuerkarteVerweise.verweis_teilweise_leer` | Befund 28 |
| Toter Verweis | EStG § 72 Abs 2: aufgehobenes Recht | `befund_estg72` | `EStG.LohnsteuerkarteVerweise.verweis_teilweise_leer` | Befund 29 |
| Toter Verweis | EStG § 73 Abs 2: § 62 Abs 2 | `befund_estg73` | `EStG.LohnsteuerkarteVerweise.verweis_teilweise_leer` | Befund 30 |
| Toter Verweis | EStG § 74: § 48 Abs 3 und § 57 Abs 4 BAO | `befund_estg74` | `EStG.LohnsteuerkarteVerweise.verweis_teilweise_leer` | Befund 31 |
| Toter Verweis | EStG § 75 Abs 1: Umrechnung in § 66 Abs 1 | `befund_estg75` | `EStG.LohnsteuerkarteVerweise.verweis_teilweise_leer` | Befund 32 |
| Mehrdeutigkeit | EStG § 69 Abs 3: „20% der Lohnsteuer“ | `befund_estg69` | `EStG.LohnsteuerBesondere.heeres_lesarten_weichen_ab_gdw` | Befund 33 |
| Widerspruch (zwischen Kollisionsregeln, je für sich angewandt) | Kollisionsregeln (lex posterior, lex specialis, lex superior) | `befund_kollisionsregeln` | `Grundlagen.Stufenbau.regelkonflikt_posterior_specialis` | nein |
| Toter Verweis (teilweise) | EPG § 19 Abs 2 Z 4 verweist auf § 5 Abs 1 Z 3 | `befund_epg_verweis` | `EPG.Begruendung.fassung_nach_begruendung` | nein |
| Schwellenfehler | WerbeAbgG: Freigrenze 10 000 Euro, Sprung bei der Abgabe | `befund_werbeabgabe` | `WerbeAbgG.Abgabe.sprung_an_der_grenze` | nein |
| Lücke | WTBG § 127 Abs 3: genau 25 000 Euro | `befund_wtbg_luecke` | `WTBG.Disziplinar.ersatz_luecke_25000` | nein |
| Leerlauf | BezG § 26 Abs 3 Z 2: Untergrenze 48 %, ohne Kürzung nie wirksam | `befund_bezg_untergrenze` | `BezugeG.Ruhebezug.untergrenze_ohne_wirkung` | nein |

‚Offenes Recht: Befund 1 bis 33‘ sind die Befunde, die die Plattform bis 28. 12. 2026 unabhängig gemeldet hat (https://offenesrecht.at/#/code/befund/1 bis `…/33`); Befund 1 bis 15 sind Mehrdeutigkeiten. Die ersten acht: drei zur Kalenderrechnung (eine Frist in § 3 KSchG, zwei Zustellzeitpunkte in
§ 26 Abs 2 und § 10 Abs 1 ZustG; Offenes Recht schreibt zu Befund 3 selbst: ‚eine Zustellfiktion, keine Frist‘), fünf weitere (§ 13 ZustG: wer Empfänger ist; § 19 Abs 3 StGB: Rundung; § 73 Abs 3 AVG: Einlangenstag; § 33 Abs 2 StGB: Reichweite von „vorsätzliche“; § 25 ZustG: Tag der Zustellung).
Die Zuordnung ist nachgesehen (Befund 1 bis 3 über die öffentliche API am 10. 12. 2026, Befund 4 bis 8 anhand der Rohdaten vom 14. 12. 2026). Bei Befund 3 nimmt Offenes Recht als zweite Lesart § 903 ABGB, nicht § 33 AVG; im Ergebnis ist das hier die Lesart `sonntagFeiertag`
(siehe `ZustG.Uebersendung`), deshalb belegt `befund_zustg10` beide Abweichungen.
Unser Befund zu § 26 ZustG steht seit 5. 12. 2026 im Modul (Issue 5), der zu § 3 KSchG seit 10. 12. 2026, der zu § 10 ZustG ist neu (`ZustG.Uebersendung`); die Module zu Befund 4 bis 8 (`ZustG.Empfaenger`, `StGB.Ersatzfreiheitsstrafe`, `AVG.Entscheidungsfrist`,
`StGB.Erschwerungsgruende`, `ZustG.OeffentlicheBekanntmachung`) prüfen jede Frage selbst am Gesetzestext, an der Rechtsprechung und an den Materialien; bei Befund 4 und 6 ist eine der Lesarten deutlich besser gestützt als die andere, bei 5, 7 und 8 fand sich keine Entscheidung.
Zu Befund 9 bis 13 (`StGB.Bewaehrungshilfe`, `ABGB.MuendelsichereLiegenschaften`, `ABGB.UnechterBesitz`, `ABGB.Uferbefestigung`, `ABGB.ErsitzungDreissigJahre`) gilt dasselbe: eigene Prüfung am Gesetzestext, an der Rechtsprechung und an den Materialien.
Befund 9 (OGH 11 Os 154/17g) und Befund 12 (OGH 1 Ob 31/79 mit § 41 Abs 3 WRG) sind durch Rechtsprechung geklärt: Der Eintrag belegt die Lesartendifferenz, die Entscheidung steht im Modul. Bei Befund 10 spricht die Vorgängerfassung (bis 30. 6. 2001 „und“)
für die kumulative Lesart, bei 11 und 13 ist eine Lesart besser gestützt, aber ohne Entscheidung zur Satzstruktur.
Zu Befund 14 und 15 (`ABGB.BessererKaeufer`, `KSchG.Heimvertrag`) gilt dasselbe, beide sind im Wortlaut offen und ohne Entscheidung: Bei Befund 14 sagen die Materialien zum HaRÄG nichts zu § 1084 (der Verweis wurde nicht angepasst, die Vermutung läuft nach Lesart B leer);
bei Befund 15 stützen die Materialien (Justizausschussbericht 377 BlgNR XXII. GP) Lesart B etwas besser, äußern sich aber nicht zum Entgelt unter 300 Euro. Die Lesarten unterscheiden sich in beiden Fällen nur in einem engen Bereich.
Befund 16 bis 33 (alle zum EStG 1988, abgerufen am 28. Dezember 2026) wurden selbst am RIS-Text, an der Richtlinienebene und in Stichproben an der Rechtsprechung geprüft; die Lesarten stehen als Funktionen in den genannten Modulen.
Bei Befund 25 und 32 kommen wir zu einem anderen Ergebnis als Offenes Recht (Verweis auf eine ausgewechselte Regel statt Mehrdeutigkeit); Befund 24 halten wir nur für teilweise berechtigt. Die §§ 49 bis 75, die Befund 25 bis 32 betreffen, werden für Lohnzahlungszeiträume ab 1994 nicht mehr angewendet (§ 127 Abs 1 EStG).

## Befunde

* **27 von 41 Einträgen sind Mehrdeutigkeiten** (`register_arten`): sieben betreffen Fristen, Stichtage, Werktage und Zustelltage, eine die Reihenfolge zweier Rechenschritte (BezG), eine die Rundung (StGB § 19), eine die Reichweite eines Beiworts (StGB § 33),
  eine die Person des Adressaten (ZustG § 13), fünf die Bedeutung von „oder“, „und“ und der Aufzählung (StGB § 50, ABGB § 219, § 345, § 413, § 1468), eine den Zeitraum einer Vermutung nach geänderter Verweisung (ABGB § 1084) und eine, ob ein Betrag an die Stelle einer Grenze tritt oder zu ihr hinzukommt (KSchG § 27g). Dazu kommen aus dem EStG 1988: Grenzen und Deckel (§ 45, § 27 Abs 7, § 33 Abs 7), Personen (§ 35), Monate (§ 11), Gleichstand (§ 17), Freigrenze oder Freibetrag (§ 22), Volumen (§ 33a) und ein Wortlautfehler (§ 69 Abs 3).
* **Die Sätze der Register stützen sich auf Sätze der Module** (`register_belegt`): Es gibt keinen Eintrag ohne Beweis, weil `BelegterEintrag` den Beweis als Feld trägt.
* **33 Einträge hat Offenes Recht unabhängig gemeldet** (`register_offenes_recht`): 24 führen wir als Mehrdeutigkeit, 9 als Verweis ins Leere.
* **Zu Redundanz und Zirkelverweis gibt es keinen Eintrag:** Im Lesestand fand sich kein Modulsatz in dieser Form (`VoBG.Eintragung.laender_alternative_ueberfluessig` ist eine Redundanz nur unter Annahmen über die Zahlen, kein Satz
  über das geltende Recht). Das heißt nicht, dass es keinen Befund dieser Art gibt.

## Nicht modelliert

* Die Prosa-Befunde der Dateiköpfe und von `site/befunde.md` sind nicht vollständig erfasst; das Register nimmt solche, bei denen ein vorhandener Modulsatz die Form der Art trägt.
* Die Namen der belegenden Sätze stehen als Text in `Eintrag.satz`; dass sie Deklarationen sind, prüft kein Satz hier, sondern ein Werkzeug außerhalb von Lean.
* Der EPG-Verweis: Die Ziffern der beiden Fassungen von § 5 Abs 1 EPG stehen nicht im Modul als Zahlen, sondern als Hindernisse; `ziffernVon` führt sie aus dem RIS-Text der beiden Fassungen
  (Fassung bis 31. Juli 2025 `NOR40199482`: „Z 1 aufgehoben“, Z 2 und Z 3; seit 1. August 2025 `NOR40270619`: Z 1 und Z 2) als Parameter ein.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Register: 41 Befunde der Bibliothek als Aussagen einer Befundart, mit Beweis aus den Modulsätzen | `register`, `register_belegt`, `register_arten`, `befund_vignette`, `befund_kschg3`, `befund_zustg26`, `befund_zustg10`, `befund_kollisionsregeln`, `befund_epg_verweis`, `befund_werbeabgabe`, `befund_zustg13`, `befund_stgb19`, `befund_avg73`, `befund_stgb33`, `befund_zustg25`, `befund_stgb50`, `befund_abgb219`, `befund_abgb345`, `befund_abgb413`, `befund_abgb1468`, `befund_estg45`, `befund_estg35`, `befund_estg49`, `befund_estg69`

namespace AustrianLawLean.Befunde.Register

open AustrianLawLean.Grundlagen.Befund

/-! ## Mehrdeutigkeiten -/

/-- Befund (Mehrdeutigkeit, § 11 Abs 2 Satz 2 BStMG, § 12 Abs 5 letzter Satz BStMG): Die Lesarten `wortlaut` und `beginn` der Formel „ab dem 1. Dezember 2026 zur Benützung der Mautstrecken berechtigen“ gehen
    für die Frage ‚ist eine Klebevignette zulässig?‘ verschieden aus, etwa für die Jahresvignette 2026. *Ausgewiesen:* Der Satz folgt aus `BStMG.Vignette.lesarten_weichen_ab_gdw`; der Befund steckt dort. -/
theorem befund_vignette :
    Mehrdeutigkeit (fun v : BStMG.Vignette.Vignette => v.klebevignetteZulaessig .wortlaut)
      (fun v => v.klebevignetteZulaessig .beginn) :=
  ⟨BStMG.Vignette.jahresvignette 2026, fun h =>
    (BStMG.Vignette.lesarten_weichen_ab_gdw (BStMG.Vignette.jahresvignette 2026) (by decide) (by decide)).2
      (by decide) h.symm⟩

set_option maxRecDepth 20000 in
/-- Befund (Mehrdeutigkeit, § 3 Abs 1 Satz 4 KSchG; Offenes Recht Befund 1): Die Reihenfolge der Teile von „zwölf Monaten und 14 Tagen“ (erst die Monate oder erst die Tage) ergibt beim Fristbeginn 17. Februar 2023 verschiedene
    Enden (2. und 3. März 2024). *Ausgewiesen:* Der Satz folgt aus `KSchG.Ruecktritt.reihenfolge_weicht_ab`. -/
theorem befund_kschg3 :
    Mehrdeutigkeit (KSchG.Ruecktritt.langesEnde .monateZuerst) (KSchG.Ruecktritt.langesEnde .tageZuerst) := by
  refine ⟨(⟨2023, 2, 17⟩ : Grundlagen.Datum), fun h => ?_⟩
  have h' := KSchG.Ruecktritt.reihenfolge_weicht_ab
  rw [h'.1, h'.2] at h
  revert h
  decide

set_option maxRecDepth 20000 in
/-- Befund (Mehrdeutigkeit, § 26 Abs 2 ZustG; Offenes Recht Befund 2): Zählt der Samstag als Werktag (`AVG.Fristen.werktagMoSa`) oder nicht (`AVG.Fristen.werktagMoFr`)? Bei Übergabe am Freitag, 11. Dezember 2026
    (Kalender `AVG.Fristen.kalender2026`) gilt die Zustellung ohne Nachweis am Dienstag, 15. Dezember, oder am Mittwoch, 16. Dezember. Die Parameterwahl ist eine Lesart (siehe `ZustG.Zustellung`, Annahme 1:
    Gegenschluss aus § 35 Abs 6 ZustG, BVwG W218 2289675-1, keine Entscheidung des VwGH); der Satz rechnet mit `ZustG.Zustellung.zustellungOhneNachweis`. -/
theorem befund_zustg26 :
    Mehrdeutigkeit
      (fun u : AVG.Fristen.Tag => ZustG.Zustellung.zustellungOhneNachweis (AVG.Fristen.werktagMoSa AVG.Fristen.kalender2026) u .keine)
      (fun u : AVG.Fristen.Tag => ZustG.Zustellung.zustellungOhneNachweis (AVG.Fristen.werktagMoFr AVG.Fristen.kalender2026) u .keine) :=
  ⟨AVG.Fristen.tagNr 2026 12 11, by decide⟩

set_option maxRecDepth 20000 in
/-- Das konkrete Beispiel zu `befund_zustg26`: Übergabe am Freitag, 11. Dezember 2026, ohne Nachweis. Mit Samstag als Werktag am 15. Dezember, ohne am 16. Dezember. -/
theorem befund_zustg26_beispiel :
    ZustG.Zustellung.zustellungOhneNachweis (AVG.Fristen.werktagMoSa AVG.Fristen.kalender2026) (AVG.Fristen.tagNr 2026 12 11) .keine
      = .zugestellt (AVG.Fristen.tagNr 2026 12 15) ∧
    ZustG.Zustellung.zustellungOhneNachweis (AVG.Fristen.werktagMoFr AVG.Fristen.kalender2026) (AVG.Fristen.tagNr 2026 12 11) .keine
      = .zugestellt (AVG.Fristen.tagNr 2026 12 16) := by
  decide

set_option maxRecDepth 20000 in
/-- Befund (Mehrdeutigkeit, § 10 Abs 1 Satz 3 ZustG; Offenes Recht Befund 3): Ohne Verschiebung gilt ein am Sonntag, 29. November 2026, übergebenes Dokument am Sonntag, 13. Dezember 2026, als zugestellt, bei
    Verschiebung nach § 33 Abs 2 AVG (Analogie) und ebenso bei Verschiebung auf den nächsten Werktag (`sonntagFeiertag`, im Ergebnis § 903 Satz 3 ABGB sinngemäß, die Lesart von Offenes Recht) am Montag,
    14. Dezember 2026. *Ausgewiesen:* Der Satz folgt aus `ZustG.Uebersendung.ohne_avg33_gdw` und `ZustG.Uebersendung.ohne_sonntagFeiertag_gdw` (Zieltag frei) und dem Kalender `AVG.Fristen.kalender2026`. -/
theorem befund_zustg10 :
    Mehrdeutigkeit (fun u : AVG.Fristen.Tag => ZustG.Uebersendung.zugestelltAm .ohne AVG.Fristen.kalender2026 u)
      (fun u : AVG.Fristen.Tag => ZustG.Uebersendung.zugestelltAm .avg33 AVG.Fristen.kalender2026 u) ∧
    Mehrdeutigkeit (fun u : AVG.Fristen.Tag => ZustG.Uebersendung.zugestelltAm .ohne AVG.Fristen.kalender2026 u)
      (fun u : AVG.Fristen.Tag => ZustG.Uebersendung.zugestelltAm .sonntagFeiertag AVG.Fristen.kalender2026 u) :=
  ⟨⟨AVG.Fristen.tagNr 2026 11 29,
    (ZustG.Uebersendung.ohne_avg33_gdw AVG.Fristen.kalender2026 (AVG.Fristen.tagNr 2026 11 29)).2 (by decide)⟩,
   ⟨AVG.Fristen.tagNr 2026 11 29,
    (ZustG.Uebersendung.ohne_sonntagFeiertag_gdw AVG.Fristen.kalender2026 (AVG.Fristen.tagNr 2026 11 29)).2 (by decide)⟩⟩

set_option maxRecDepth 20000 in
/-- Befund (Mehrdeutigkeit, § 28 Abs 1 PStG): „am folgenden Werktag“ ist bei Samstag als Werktag (`AVG.Fristen.werktagMoSa`) der Samstag, sonst der Montag. Tod am Freitag, 4. Dezember 2026: Die Frist endet am Samstag, 5. Dezember,
    oder am Montag, 7. Dezember. *Ausgewiesen:* folgt aus `PStG.Anzeige.todesanzeige_freitag`. -/
theorem befund_pstg28 :
    Mehrdeutigkeit
      (fun t : AVG.Fristen.Tag => PStG.Anzeige.todesanzeigeEnde (AVG.Fristen.werktagMoSa AVG.Fristen.kalender2026) t)
      (fun t : AVG.Fristen.Tag => PStG.Anzeige.todesanzeigeEnde (AVG.Fristen.werktagMoFr AVG.Fristen.kalender2026) t) := by
  refine ⟨AVG.Fristen.tagNr 2026 12 4, fun h => ?_⟩
  have h' := PStG.Anzeige.todesanzeige_freitag
  dsimp only at h
  rw [h'.1, h'.2.1] at h
  revert h
  decide

/-- Befund (Mehrdeutigkeit, § 26 Abs 3 Z 2 und Abs 4 BezG): Die Untergrenze von 48 % des Bezuges wirkt vor oder nach der Kürzung bei vorzeitigem Ruhebezug. Bei zehn Jahren Dienstzeit (120 Monate), Bezug 10 000 Euro und Kürzung um 12,6 %
    (1 260 Hundertstel Prozent) ergibt sich 4 800 Euro oder 4 195,20 Euro. *Ausgewiesen:* folgt aus `BezugeG.Ruhebezug.lesarten_gehen_auseinander`. -/
theorem befund_bezg_lesart :
    Mehrdeutigkeit (fun k : Nat => BezugeG.Ruhebezug.ruhebezugMitKuerzung .untergrenzeNachKuerzung 1000000 120 k)
      (fun k : Nat => BezugeG.Ruhebezug.ruhebezugMitKuerzung .untergrenzeVorKuerzung 1000000 120 k) := by
  refine ⟨1260, fun h => ?_⟩
  have h' := BezugeG.Ruhebezug.lesarten_gehen_auseinander
  dsimp only at h
  rw [h'.1, h'.2] at h
  revert h
  decide

/-- Befund (Mehrdeutigkeit, § 13 Abs 1 Satz 2 und Abs 3 ZustG; Offenes Recht Befund 4): Ist die Gesellschaft als Empfänger bezeichnet und ordnet das Gericht die Zustellung an eine natürliche Person an, wird nach der Lesart „Ersetzung zuerst“ an diese Person zugestellt, nach der Lesart „Empfänger zuerst“ an den
    Vertreter der Gesellschaft. *Ausgewiesen:* folgt aus `ZustG.Empfaenger.beispiel_gesellschaft_natuerliche_person` (genau dann, wenn eine Anordnung besteht und nicht beide Personen natürlich sind: `ZustG.Empfaenger.lesarten_weichen_ab_gdw`). Die Lesart „Ersetzung zuerst“ ist die besser gestützte, siehe dort. -/
theorem befund_zustg13 :
    Mehrdeutigkeit (fun v : ZustG.Empfaenger.Verfuegung => ZustG.Empfaenger.adressat .ersetzungZuerst v)
      (fun v => ZustG.Empfaenger.adressat .empfaengerZuerst v) :=
  ⟨⟨.nichtNatuerlich, some .natuerlich⟩, by decide⟩

/-- Befund (Mehrdeutigkeit, § 19 Abs 3 StGB; Offenes Recht Befund 5): Bei ungerader Zahl uneinbringlicher Tagessätze ergibt Abrunden einen Tag weniger als Aufrunden; bei drei Tagessätzen ein oder zwei Tage Ersatzfreiheitsstrafe. *Ausgewiesen:* folgt aus
    `StGB.Ersatzfreiheitsstrafe.lesarten_weichen_ab_gdw` (genau bei ungerader Zahl). -/
theorem befund_stgb19 :
    Mehrdeutigkeit (fun n : Nat => StGB.Ersatzfreiheitsstrafe.ersatzTage .ab n) (fun n => StGB.Ersatzfreiheitsstrafe.ersatzTage .auf n) :=
  ⟨3, by decide⟩

set_option maxRecDepth 20000 in
/-- Befund (Mehrdeutigkeit, § 73 Abs 3 AVG; Offenes Recht Befund 6): Zählt der Tag des Einlangens des Devolutionsantrags in die Entscheidungsfrist von sechs Monaten mit, endet sie einen Tag früher: bei Einlangen am 1. Juni 2026 am 30. November statt am 1. Dezember 2026. *Ausgewiesen:* folgt aus
    `AVG.Entscheidungsfrist.beispiel_juni_2026`. Die Lesart „nicht gezählt“ ist die einzige, die sich auf § 32 Abs 2 AVG und eine Entscheidung zu einer gleich gebauten Norm stützt (siehe dort); die andere ist eine Gegenprobe. -/
theorem befund_avg73 :
    Mehrdeutigkeit (fun e : Grundlagen.Datum => AVG.Entscheidungsfrist.fristEnde AVG.Fristen.kalender2026 .nichtGezaehlt 6 e)
      (fun e => AVG.Entscheidungsfrist.fristEnde AVG.Fristen.kalender2026 .gezaehlt 6 e) :=
  ⟨⟨2026, 6, 1⟩, by decide⟩

/-- Befund (Mehrdeutigkeit, § 33 Abs 2 StGB; Offenes Recht Befund 7): Eine nicht vorsätzliche Tat außerhalb der genannten Abschnitte unter Anwendung von Gewalt mit Waffeneinsatz ist ein Erschwerungsgrund, wenn „vorsätzliche“ nur zur ersten Alternative gehört, und keiner, wenn es auch die zweite
    erfasst. *Ausgewiesen:* folgt aus `StGB.Erschwerungsgruende.beispiel_fahrlaessige_gewalttat` (genau für nicht vorsätzliche Gewalttaten außerhalb der Abschnitte: `StGB.Erschwerungsgruende.lesarten_weichen_ab_gdw`). -/
theorem befund_stgb33 :
    Mehrdeutigkeit
      (fun p : StGB.Erschwerungsgruende.Tat × StGB.Erschwerungsgruende.Umstaende =>
        StGB.Erschwerungsgruende.erschwerungsgrund .vorsatzNurAbschnitt p.1 p.2)
      (fun p => StGB.Erschwerungsgruende.erschwerungsgrund .vorsatzAuchSonstige p.1 p.2) :=
  ⟨(⟨false, false, true⟩, StGB.Erschwerungsgruende.nurWaffe), by decide⟩

/-- Befund (Mehrdeutigkeit, § 25 Abs 1 ZustG; Offenes Recht Befund 8): Bei öffentlicher Bekanntmachung gilt die Zustellung am Tag des Fristendes (Kundmachung plus 14 Tage) oder am Tag danach; bei Kundmachung am Montag, 7. Dezember 2026, am 21. oder 22. Dezember. *Ausgewiesen:* folgt aus
    `ZustG.OeffentlicheBekanntmachung.lesarten_weichen_ab` (für jeden Kundmachungstag um genau einen Tag). -/
theorem befund_zustg25 :
    Mehrdeutigkeit (fun k : AVG.Fristen.Tag => ZustG.OeffentlicheBekanntmachung.zugestelltAm .amFristende k)
      (fun k => ZustG.OeffentlicheBekanntmachung.zugestelltAm .amTagDanach k) :=
  ⟨0, (ZustG.OeffentlicheBekanntmachung.lesarten_weichen_ab 0).1⟩

/-- Befund (Mehrdeutigkeit, § 50 Abs 2 StGB; Offenes Recht Befund 9; durch Rechtsprechung geklärt): Wird der Rechtsbrecher nach einem Sexualdelikt (Z 2a) bedingt entlassen und ist die Prognose nicht ungünstig, ist die Bewährungshilfe nach der
    Lesart „nur Z 1 und Z 2“ (so OGH 11 Os 154/17g) anzuordnen, nach der Lesart „bis Z 2a“ ist von ihr abzusehen. *Ausgewiesen:* folgt aus `StGB.Bewaehrungshilfe.lesarten_weichen_ab_gdw`; die Lesart `.nurZ1undZ2` ist die der Rechtsprechung. -/
theorem befund_stgb50 :
    Mehrdeutigkeit (fun x : StGB.Bewaehrungshilfe.Ziffer × AustrianLawLean.Grundlagen.Wertung.Wertung =>
        StGB.Bewaehrungshilfe.bewaehrungshilfe .nurZ1undZ2 x.1 x.2)
      (fun x => StGB.Bewaehrungshilfe.bewaehrungshilfe .bisZ2a x.1 x.2) :=
  ⟨(.z2a, .ja), by decide⟩

/-- Befund (Mehrdeutigkeit, § 219 Abs 1 ABGB; Offenes Recht Befund 10): Eine inländische Liegenschaft, die ausschließlich oder überwiegend gewerblich genutzt wird (ohne Abbaubetrieb), ist nach der Lesart „alternativ“ geeignet, nach „kumulativ“ nicht genannt.
    *Ausgewiesen:* folgt aus `ABGB.MuendelsichereLiegenschaften.lesarten_weichen_ab_gdw`. Für „kumulativ“ spricht die Vorgängerfassung (bis 30. 6. 2001 „und“); eine Entscheidung fand sich nicht. -/
theorem befund_abgb219 :
    Mehrdeutigkeit (fun g : ABGB.MuendelsichereLiegenschaften.Liegenschaft => ABGB.MuendelsichereLiegenschaften.eignung .alternativ g)
      (fun g => ABGB.MuendelsichereLiegenschaften.eignung .kumulativ g) :=
  ⟨⟨true, false, true⟩, by decide⟩

/-- Befund (Mehrdeutigkeit, § 345 ABGB; Offenes Recht Befund 11): Wer sich nur in den Besitz eindrängt, ist nach der Lesart „alternativ“ unechter, nach „kumulativ“ echter Besitzer. *Ausgewiesen:* folgt aus `ABGB.UnechterBesitz.lesarten_weichen_ab_gdw`;
    für „alternativ“ spricht § 1464 ABGB (Beobachtung, keine Entscheidung). -/
theorem befund_abgb345 :
    Mehrdeutigkeit (fun e : ABGB.UnechterBesitz.Erwerb => ABGB.UnechterBesitz.besitzart .alternativ e)
      (fun e => ABGB.UnechterBesitz.besitzart .kumulativ e) :=
  ⟨⟨true, false, false⟩, by decide⟩

/-- Befund (Mehrdeutigkeit, § 413 ABGB; Offenes Recht Befund 12; durch Rechtsprechung geklärt): Die Befestigung des eigenen Ufers braucht nach der Lesart „nur ähnliche Anlagen“ keine Erlaubnis, nach „auch Befestigung“ schon.
    *Ausgewiesen:* folgt aus `ABGB.Uferbefestigung.lesarten_weichen_ab_gdw`; `.nurAehnliche` ist die Lesart der Rechtsprechung (OGH 1 Ob 31/79 mit § 41 Abs 3 WRG). -/
theorem befund_abgb413 :
    Mehrdeutigkeit (fun m : ABGB.Uferbefestigung.Massnahme => ABGB.Uferbefestigung.erlaubnisNoetig .nurAehnliche m)
      (fun m => ABGB.Uferbefestigung.erlaubnisNoetig .auchBefestigung m) :=
  ⟨.uferbefestigung, by decide⟩

/-- Befund (Mehrdeutigkeit, § 1468 ABGB; Offenes Recht Befund 13): Gibt es ordentliche öffentliche Bücher und ist die Sache nicht auf den Namen des Ausübenden eingetragen, gilt die dreißigjährige Frist nach der Lesart „zwei Alternativen“, nach „Bücher immer“ ist
    sie nicht erfasst. *Ausgewiesen:* folgt aus `ABGB.ErsitzungDreissigJahre.lesarten_weichen_ab_gdw`; die Anwendung durch den OGH (8 Ob 645/93) ist nur mit der ersten Lesart vereinbar, ausdrücklich ausgelegt ist der Satz nicht. -/
theorem befund_abgb1468 :
    Mehrdeutigkeit (fun s : ABGB.ErsitzungDreissigJahre.Lage => ABGB.ErsitzungDreissigJahre.frist .zweiAlternativen s)
      (fun s => ABGB.ErsitzungDreissigJahre.frist .buecherImmer s) :=
  ⟨⟨true, false, false⟩, by decide⟩

/-- Befund (Mehrdeutigkeit, § 1084 Satz 2 ABGB; Offenes Recht Befund 14): Ohne ausdrückliche Zeitbestimmung und bei einer vom Verkäufer nach § 1082 gesetzten Frist (hier bis 14. März 2027) gilt nach der Lesart „gesetzte Frist“ diese Frist als Zeit,
    nach der Lesart „Leerlauf“ ergibt sich aus § 1084 keine Zeit. *Ausgewiesen:* folgt aus `ABGB.BessererKaeufer.lesarten_zeit_weichen_ab_gdw`; eine Entscheidung fand sich nicht, die Materialien zum HaRÄG nennen § 1084 nicht. -/
theorem befund_abgb1084 :
    Mehrdeutigkeit (fun f : Option AustrianLawLean.Grundlagen.Datum => ABGB.BessererKaeufer.zeitende1084L .gesetzteFrist none f)
      (fun f => ABGB.BessererKaeufer.zeitende1084L .leerlauf none f) :=
  ⟨some ⟨2027, 3, 14⟩, by decide⟩

/-- Befund (Mehrdeutigkeit, § 27g Abs 1 Satz 1 KSchG; Offenes Recht Befund 15): Bei Sozialhilfe und einem Monatsentgelt von 200 Euro ist die Höchstgrenze der Kaution nach der Lesart ‚Monatsentgelt und 300 Euro‘ 200 Euro, nach der Lesart ‚nur 300 Euro‘ 300 Euro.
    *Ausgewiesen:* folgt aus `KSchG.Heimvertrag.lesarten_kaution_weichen_ab_gdw`; eine Entscheidung fand sich nicht, die Materialien (Justizausschussbericht 377 BlgNR XXII. GP) stützen ‚nur 300 Euro‘ etwas besser, ohne den Fall zu nennen. -/
theorem befund_kschg27g :
    Mehrdeutigkeit (fun e : Nat => KSchG.Heimvertrag.kautionHoechstL .monatsentgeltUndGrenze true e)
      (fun e => KSchG.Heimvertrag.kautionHoechstL .nurGrenze true e) :=
  ⟨20000, by decide⟩

/-! ## EStG 1988: Offenes Recht Befund 16 bis 33 -/

/-- Befund (Mehrdeutigkeit, § 45 Abs 1 EStG; Offenes Recht Befund 16): Ein ungerundeter Jahresbetrag von 300,0088 Euro wird nach der Lesart „vor dem Abrunden“ mit 300 Euro, nach „nach dem Abrunden“ mit
    null festgesetzt. *Ausgewiesen:* folgt aus `EStG.Veranlagungsverfahren.vorauszahlung_lesarten_fall`. -/
theorem befund_estg45 :
    Mehrdeutigkeit (EStG.Veranlagungsverfahren.vorauszahlungLesartVorAbrunden 28847)
      (EStG.Veranlagungsverfahren.vorauszahlungLesartNachAbrunden 28847) := by
  refine ⟨4, fun h => ?_⟩
  rw [EStG.Veranlagungsverfahren.vorauszahlung_lesarten_fall.1, EStG.Veranlagungsverfahren.vorauszahlung_lesarten_fall.2] at h
  exact absurd h (by decide)

/-- Befund (Mehrdeutigkeit, § 33 Abs 7 lit b EStG; Offenes Recht Befund 17): Bei zwei Kindern und 900 Euro Steuer des Partners besteht nach der festen 700-Euro-Grenze kein Anspruch, nach der vervielfachten Grenze
    schon. *Ausgewiesen:* folgt aus `EStG.Absetzbetraege.kindermehr_partner_beispiele`. -/
theorem befund_estg33abs7 :
    Mehrdeutigkeit EStG.Absetzbetraege.kindermehrPartnerUnterGrenzeFest (EStG.Absetzbetraege.kindermehrPartnerUnterGrenzeVervielfacht 2) := by
  refine ⟨90000, fun h => ?_⟩
  have h' := EStG.Absetzbetraege.kindermehr_partner_beispiele
  rw [h'.1, h'.2.1] at h
  exact absurd h (by decide)

/-- Befund (Mehrdeutigkeit, § 35 Abs 1 EStG; Offenes Recht Befund 18): Bezieht nur eine andere Person Pflegegeld, gibt die Lesart „Gesamt“ keinen Freibetrag, die Lesart „je Person“ schon (Grad 60 Prozent).
    *Ausgewiesen:* folgt aus `EStG.Belastung.freibetrag_lesarten_weichen_ab_gdw`. -/
theorem befund_estg35 :
    Mehrdeutigkeit (EStG.Belastung.freibetragLesartGesamtCent 60 false) (fun _ : Bool => EStG.Belastung.freibetragLesartPersonCent 60 false) :=
  ⟨true, (EStG.Belastung.freibetrag_lesarten_weichen_ab_gdw 60 false true).2 (by decide)⟩

/-- Befund (Verweis ins Leere, § 10 Abs 5 Z 2 und 3 EStG, gültig bis 31. Dezember 2026; Offenes Recht Befund 19): „Abs. 7 Z 2“, Abs 7 hat seit 2023 keine Ziffern. *Ausgewiesen:* folgt aus
    `EStG.LohnsteuerkarteVerweise.verweis_teilweise_leer`. -/
theorem befund_estg10 : TeilweiseLeer EStG.LohnsteuerkarteVerweise.besteht .p10abs7z2 :=
  EStG.LohnsteuerkarteVerweise.verweis_teilweise_leer .p10abs7z2

/-- Befund (Mehrdeutigkeit, § 11 Abs 1 Z 2 EStG; Offenes Recht Befund 20): Sechs volle Monate und 15 Tage sind sieben oder sechs Monate. *Ausgewiesen:* folgt aus
    `EStG.Gewinnfreibetrag.ifb_monate_lesarten_weichen_ab_gdw`. -/
theorem befund_estg11 :
    Mehrdeutigkeit (EStG.Gewinnfreibetrag.ifbMonate true 6) (EStG.Gewinnfreibetrag.ifbMonate false 6) :=
  ⟨15, (EStG.Gewinnfreibetrag.ifb_monate_lesarten_weichen_ab_gdw 6 15).2 (by decide)⟩

/-- Befund (Mehrdeutigkeit, § 17 Abs 3a Z 5 EStG; Offenes Recht Befund 21): Bei gleich hohen Betriebseinnahmen kann 45 oder 20 Prozent gelten. *Ausgewiesen:* folgt aus
    `EStG.Pauschalierung.mischbetrieb_lesarten_weichen_ab_gdw`. -/
theorem befund_estg17 :
    Mehrdeutigkeit (EStG.Pauschalierung.massgeblichBeiGleichstand false 2000000) (EStG.Pauschalierung.massgeblichBeiGleichstand true 2000000) :=
  ⟨2000000, (EStG.Pauschalierung.mischbetrieb_lesarten_weichen_ab_gdw 2000000 2000000).2 rfl⟩

/-- Befund (Mehrdeutigkeit, § 22 Z 1 lit a EStG; Offenes Recht Befund 22): Die Studienbeihilfe als Freigrenze oder Freibetrag. *Ausgewiesen:* folgt aus
    `EStG.Einkunftsarten.stipendium_lesarten_weichen_ab_gdw`. -/
theorem befund_estg22 :
    Mehrdeutigkeit (fun s => EStG.Einkunftsarten.stipendiumEinkommensersatzCent .freigrenze s 1000000)
      (fun s => EStG.Einkunftsarten.stipendiumEinkommensersatzCent .freibetrag s 1000000) :=
  ⟨1200000, (EStG.Einkunftsarten.stipendium_lesarten_weichen_ab_gdw 1200000 1000000).2 (by decide)⟩

/-- Befund (Mehrdeutigkeit, § 27 Abs 7 EStG; Offenes Recht Befund 23): Die 15 000 Euro begrenzen die Ausschüttung oder den steuerfreien Betrag. *Ausgewiesen:* folgt aus
    `EStG.Kapitalertraege.mifi_lesarten_weichen_ab_gdw`. -/
theorem befund_estg27 :
    Mehrdeutigkeit EStG.Kapitalertraege.mifiFreiAusschuettungGedeckeltCent EStG.Kapitalertraege.mifiFreiBetragGedeckeltCent :=
  ⟨2500000, (EStG.Kapitalertraege.mifi_lesarten_weichen_ab_gdw 2500000).2 (by decide)⟩

/-- Befund (Mehrdeutigkeit, § 33a Abs 2 und Abs 6 Z 1 lit c EStG; Offenes Recht Befund 24): Das Restvolumen mit oder ohne den Höchststeuersatz-Grenzbetrag. *Ausgewiesen:* folgt aus
    `EStG.Tarifstellen.restVolumen_lesarten_weichen_ab_gdw`. -/
theorem befund_estg33a :
    Mehrdeutigkeit (fun d : Int => EStG.Tarifstellen.restVolumen false d 90 89) (fun d => EStG.Tarifstellen.restVolumen true d 90 89) :=
  ⟨100, (EStG.Tarifstellen.restVolumen_lesarten_weichen_ab_gdw 100 90 89).2 (by decide)⟩

/-- Befund (Verweis ins Leere, § 54 Abs 2 EStG; Offenes Recht Befund 25; nicht mehr angewendet): Die Umrechnung steht nicht mehr in § 66 Abs 1. *Ausgewiesen:* folgt aus
    `EStG.LohnsteuerkarteVerweise.verweis_teilweise_leer`. -/
theorem befund_estg54 : TeilweiseLeer EStG.LohnsteuerkarteVerweise.besteht .p66abs1Umrechnung :=
  EStG.LohnsteuerkarteVerweise.verweis_teilweise_leer .p66abs1Umrechnung

/-- Befund (Verweis ins Leere, § 49 Abs 1 EStG; Offenes Recht Befund 26; nicht mehr angewendet): § 48 hat keinen Abs 3 mehr. *Ausgewiesen:* folgt aus `verweis_teilweise_leer`. -/
theorem befund_estg49 : TeilweiseLeer EStG.LohnsteuerkarteVerweise.besteht .p48abs3 :=
  EStG.LohnsteuerkarteVerweise.verweis_teilweise_leer .p48abs3

/-- Befund (Verweis ins Leere, § 57 Abs 4 EStG; Offenes Recht Befund 27; nicht mehr angewendet): § 62 hat keinen Abs 1. -/
theorem befund_estg57 : TeilweiseLeer EStG.LohnsteuerkarteVerweise.besteht .p62abs1 :=
  EStG.LohnsteuerkarteVerweise.verweis_teilweise_leer .p62abs1

/-- Befund (Verweis ins Leere, § 58 Abs 1 und 3 EStG; Offenes Recht Befund 28; nicht mehr angewendet): § 57 BAO hat keinen Abs 4. -/
theorem befund_estg58 : TeilweiseLeer EStG.LohnsteuerkarteVerweise.besteht .bao57abs4 :=
  EStG.LohnsteuerkarteVerweise.verweis_teilweise_leer .bao57abs4

/-- Befund (Verweis ins Leere, § 72 Abs 2 EStG; Offenes Recht Befund 29; nicht mehr angewendet): § 57 Abs 2 Z 3 lit b ist aufgehoben (der Verweis auf § 57 Abs 4 BAO steht bei Befund 28). -/
theorem befund_estg72 : TeilweiseLeer EStG.LohnsteuerkarteVerweise.besteht .p57litb :=
  EStG.LohnsteuerkarteVerweise.verweis_teilweise_leer .p57litb

/-- Befund (Verweis ins Leere, § 73 Abs 2 EStG; Offenes Recht Befund 30; nicht mehr angewendet): § 62 hat keinen Abs 2. -/
theorem befund_estg73 : TeilweiseLeer EStG.LohnsteuerkarteVerweise.besteht .p62abs2 :=
  EStG.LohnsteuerkarteVerweise.verweis_teilweise_leer .p62abs2

/-- Befund (Verweis ins Leere, § 74 Abs 2 und 5 EStG; Offenes Recht Befund 31; nicht mehr angewendet): § 48 Abs 3 und § 57 Abs 4 BAO bestehen beide nicht mehr. -/
theorem befund_estg74 :
    TeilweiseLeer EStG.LohnsteuerkarteVerweise.besteht .p48abs3 ∧ TeilweiseLeer EStG.LohnsteuerkarteVerweise.besteht .bao57abs4 :=
  ⟨befund_estg49, befund_estg58⟩

/-- Befund (Verweis ins Leere, § 75 Abs 1 EStG; Offenes Recht Befund 32; nicht mehr angewendet): Wie Befund 25, die Umrechnung steht nicht mehr in § 66 Abs 1. -/
theorem befund_estg75 : TeilweiseLeer EStG.LohnsteuerkarteVerweise.besteht .p66abs1Umrechnung :=
  befund_estg54

/-- Befund (Mehrdeutigkeit, § 69 Abs 3 Satz 1 EStG; Offenes Recht Befund 33): „20% der Lohnsteuer“: 20 % des Überschusses oder 20 % der Tarifsteuer. *Ausgewiesen:* folgt aus
    `EStG.LohnsteuerBesondere.heeres_lesarten`. -/
theorem befund_estg69 :
    Mehrdeutigkeit (fun _ : Unit => EStG.LohnsteuerBesondere.heeresEinbehaltLesartA 12000 1)
      (fun _ => EStG.LohnsteuerBesondere.heeresEinbehaltLesartB 3000) :=
  ⟨(), EStG.LohnsteuerBesondere.heeres_lesarten.2.2.2.2⟩

/-! ## Widerspruch: zwei Kollisionsregeln -/

/-- Die Entscheidung einer Kollisionsregel über zwei Normen als Regel im Sinn von `Grundlagen.Befund.Rechtsregel`: Sachverhalt ist das Paar der Normen, Rechtsfolge, welche Norm vorgeht; `none`, wenn die Regel nichts entscheidet
    (`Grundlagen.Stufenbau.Ausgang.offen`). Die Spezialität ist der Parameter `Grundlagen.Stufenbau.spezBsp`. -/
def kollisionsregel (r : Grundlagen.Stufenbau.Regel) :
    Rechtsregel (Grundlagen.Stufenbau.Norm × Grundlagen.Stufenbau.Norm) Grundlagen.Stufenbau.Ausgang :=
  fun p =>
    match Grundlagen.Stufenbau.urteil Grundlagen.Stufenbau.spezBsp r p.1 p.2 with
    | .offen => none
    | .erstes => some .erstes
    | .zweites => some .zweites

/-- Unvereinbar sind die Entscheidungen „die erste Norm geht vor“ und „die zweite Norm geht vor“. -/
def gegensatz (a b : Grundlagen.Stufenbau.Ausgang) : Prop :=
  (a = .erstes ∧ b = .zweites) ∨ (a = .zweites ∧ b = .erstes)

/-- Befund (Widerspruch, Metaregeln): Lex posterior gegen lex specialis entscheidet beim späteren allgemeinen und früheren besonderen Bundesgesetz gegensätzlich (§ 9 ABGB sagt nur „abgeändert oder
    ausdrücklich aufgehoben“; welche der beiden vorgeht, ist im Modell die Vorrangfrage); ebenso lex superior gegen lex posterior beim älteren Verfassungsgesetz und späteren einfachen Gesetz.
    **Was der Satz zeigt und was nicht:** Die beiden „Regeln“ sind Kollisionsregeln, je für sich angewandt; ihre „Rechtsfolge“ ist, welche Norm vorgeht. Es ist kein Widerspruch zweier Rechtsnormen, die
    einem Sachverhalt unvereinbare Rechtsfolgen anordnen, und kein Befund, dass das Recht hier keine Antwort gibt: Für das Verfassungsgesetz gegen das einfache Gesetz steht die Rangordnung (Art 44 Abs 1 B-VG)
    im Modul `Grundlagen.Stufenbau` neben den Regeln, dort ist nur die Reihenfolge der Regeln Parameter (`Grundlagen.Stufenbau.metaregel_aendert_antwort`). Der Satz sagt: Wer eine Kollisionsregel allein anwendet,
    kann ein anderes Ergebnis bekommen als mit einer anderen; ein Widerspruch der Logik ist er nicht. *Ausgewiesen:* folgt aus `Grundlagen.Stufenbau.regelkonflikt_posterior_specialis` und
    `Grundlagen.Stufenbau.regelkonflikt_superior_posterior`. -/
theorem befund_kollisionsregeln :
    Widerspruch (kollisionsregel .posterior) (kollisionsregel .specialis) gegensatz ∧
    Widerspruch (kollisionsregel .superior) (kollisionsregel .posterior) gegensatz := by
  have h1 := Grundlagen.Stufenbau.regelkonflikt_posterior_specialis
  have h2 := Grundlagen.Stufenbau.regelkonflikt_superior_posterior
  refine ⟨⟨(Grundlagen.Stufenbau.allgemeinSpaet, Grundlagen.Stufenbau.speziellFrueh), .erstes, .zweites, ?_, ?_, Or.inl ⟨rfl, rfl⟩⟩,
    ⟨(Grundlagen.Stufenbau.verfassungAlt, Grundlagen.Stufenbau.allgemeinSpaet), .erstes, .zweites, ?_, ?_, Or.inl ⟨rfl, rfl⟩⟩⟩
  · simp [kollisionsregel, h1.1]
  · simp [kollisionsregel, h1.2.1]
  · simp [kollisionsregel, h2.1]
  · simp [kollisionsregel, h2.2]

/-- Der Widerspruch gilt auch mit vertauschten Regeln (`Grundlagen.Befund.widerspruch_symm`, `gegensatz` ist symmetrisch). -/
theorem befund_kollisionsregeln_vertauscht :
    Widerspruch (kollisionsregel .specialis) (kollisionsregel .posterior) gegensatz :=
  widerspruch_symm (fun a b h => by
    rcases h with ⟨ha, hb⟩ | ⟨ha, hb⟩
    · exact Or.inr ⟨hb, ha⟩
    · exact Or.inl ⟨hb, ha⟩) befund_kollisionsregeln.1

/-! ## Toter Verweis: § 19 Abs 2 Z 4 EPG verweist auf § 5 Abs 1 Z 3 -/

/-- Die Ziffern von § 5 Abs 1 EPG je Fassung (Parameter, aus dem RIS-Text der Fassungen): bis 31. Juli 2025 `NOR40199482` Z 2 und Z 3 (Z 1 aufgehoben), seit 1. August 2025 `NOR40270619` Z 1 und Z 2. -/
def ziffernVon : EPG.Begruendung.Fassung → List Nat
  | .bisJuli2025 => [2, 3]
  | .seitAugust2025 => [1, 2]

/-- Die Ziffer `z` des § 5 Abs 1 EPG besteht für eine Partnerschaft, die am Tag `begruendet` begründet wurde: Stichtag ist der Begründungstag, weil § 45 Abs 5 Z 2 EPG für Partnerschaften vor dem 1. August 2025 die alte Fassung
    des § 5 Abs 1 weiter anwendet (`EPG.Begruendung.fassungNachBegruendung`). -/
def zifferBesteht (begruendet : Grundlagen.Datum) (z : Nat) : Prop :=
  z ∈ ziffernVon (EPG.Begruendung.fassungNachBegruendung begruendet)

/-- Für eine am 1. August 2025 begründete Partnerschaft besteht Z 3 des § 5 Abs 1 nicht. -/
theorem ziffer3_neu : ¬ zifferBesteht ⟨2025, 8, 1⟩ 3 := by
  unfold zifferBesteht
  decide

/-- Für eine am 31. Juli 2025 begründete Partnerschaft besteht Z 3 des § 5 Abs 1. -/
theorem ziffer3_alt : zifferBesteht ⟨2025, 7, 31⟩ 3 := by
  unfold zifferBesteht
  decide

/-- Befund (Verweis ins Leere, teilweise; Spannung in `EPG.Nichtigkeit`): § 19 Abs 2 Z 4 EPG verweist auf „§ 5 Abs. 1 Z 3“. Für Partnerschaften, die vor dem 1. August 2025 begründet wurden, besteht diese Ziffer (alte Fassung, § 45 Abs 5 Z 2),
    für solche ab dem 1. August 2025 nicht: Der Verweis ist nicht tot, sondern teilweise leer (Grenzen beidseitig: Begründung am 31. Juli 2025 besteht, am 1. August 2025 nicht). Der Satz sagt, dass das Modell (die Ziffern der beiden Fassungen
    nach `ziffernVon`) den Verweis ins Leere führt; ob das Gesetz den Verweis auf Z 2 meint, entscheidet er nicht (`EPG.Nichtigkeit`, Lesart). *Ausgewiesen:* Die Fassungswahl folgt aus `EPG.Begruendung.fassung_nach_begruendung`. -/
theorem befund_epg_verweis :
    TeilweiseLeer zifferBesteht 3 ∧ VerweisInsLeere zifferBesteht ⟨2025, 8, 1⟩ 3 ∧ ¬ VerweisInsLeere zifferBesteht ⟨2025, 7, 31⟩ 3 :=
  ⟨⟨⟨⟨2025, 8, 1⟩, ziffer3_neu⟩, ⟨⟨2025, 7, 31⟩, ziffer3_alt⟩⟩, ziffer3_neu, fun h => h ziffer3_alt⟩

/-! ## Schwellenfehler: Freigrenze der Werbeabgabe -/

/-- Das Netto eines abgabepflichtigen Jahresentgelts in Cent: Entgelt minus Werbeabgabe (`WerbeAbgG.Abgabe.abgabeJahr`), ohne Überwälzung der Abgabe (Annahme). -/
def nettoWerbung (entgelt : Nat) : Int := (entgelt : Int) - (WerbeAbgG.Abgabe.abgabeJahr entgelt : Int)

/-- Befund (Schwellenfehler, § 4 Abs 4 WerbeAbgG in der Lesart der Freigrenze): Bei 9 999,99 Euro abgabepflichtigem Entgelt im Jahr fällt keine Abgabe an, bei 10 000,00 Euro 500,00 Euro. Ein Cent mehr Entgelt senkt das Netto um 499,99 Euro
    (49 999 Cent). Der Satz gilt nur in der Lesart der Freigrenze; die andere Lesart (nur die Leistungen ab Erreichen der Grenze belastet) ist nicht modelliert, und es gibt keinen Rechtsprechungsbeleg (siehe `WerbeAbgG.Abgabe`).
    *Ausgewiesen:* folgt aus `WerbeAbgG.Abgabe.sprung_an_der_grenze`. -/
theorem befund_werbeabgabe : Schwellensprung nettoWerbung 49999 := by
  refine ⟨WerbeAbgG.Abgabe.freigrenze - 1, ?_⟩
  have h := WerbeAbgG.Abgabe.sprung_an_der_grenze
  have e : WerbeAbgG.Abgabe.freigrenze - 1 + 1 = WerbeAbgG.Abgabe.freigrenze := by decide
  unfold nettoWerbung
  rw [e, h.1, h.2]
  unfold WerbeAbgG.Abgabe.freigrenze
  decide

/-! ## Lücke: § 127 Abs 3 WTBG 2017 bei genau 25 000 Euro -/

/-- Die Dauer der ersatzweisen Untersagung als Regel: Sachverhalt ist die Geldbuße in Cent, Rechtsfolge die Dauer in Monaten; `none`, wo das Gesetz keine Dauer regelt
    (`WTBG.Disziplinar.Ersatz.nichtGeregelt`). -/
def ersatzdauer : Rechtsregel Nat Nat := fun cent =>
  match WTBG.Disziplinar.ersatzuntersagung cent with
  | .monate n => some n
  | .nichtGeregelt => none

/-- Befund (Lücke, § 127 Abs 3 Satz 4 WTBG 2017): Erfasst sind Geldbußen im erhöhten Rahmen bei schwerem Schaden (§ 127 Abs 2: 2 000 bis 30 000 Euro, `WTBG.Disziplinar.geldbusseImRahmen`); für genau 25 000 Euro nennt das Gesetz
    keine Dauer. Die Staffel „unter 20 000 Euro“, „ab 20 000 Euro jedoch unter 25 000 Euro“, „über 25 000 Euro“ lässt diesen einen Betrag aus. *Ausgewiesen:* folgt aus `WTBG.Disziplinar.ersatz_luecke_25000`. -/
theorem befund_wtbg_luecke :
    Luecke [ersatzdauer] (fun cent => WTBG.Disziplinar.geldbusseImRahmen .sonstiges true cent = true) := by
  refine ⟨2500000, by decide, ?_⟩
  intro r hr
  have hr' : r = ersatzdauer := List.mem_singleton.mp hr
  subst hr'
  have h := (WTBG.Disziplinar.ersatz_luecke_25000).1
  simp [ersatzdauer, h]

/-! ## Leerlauf: die Untergrenze des Ruhebezugs ohne Kürzung -/

/-- Die Untergrenze des Ruhebezugs (§ 26 Abs 3 Z 2 BezG) als Regel: Sachverhalt ist der Bezug in Cent mit der ruhebezugsfähigen Gesamtzeit in Monaten (ohne Kürzung), Rechtsfolge die Anhebung auf 48 % des Bezuges; `none`, wo der Ruhebezug die
    Untergrenze ohne sie schon erreicht. -/
def untergrenzeRegel : Rechtsregel (Nat × Nat) Nat := fun p =>
  if BezugeG.Ruhebezug.ruhebezugOhneUntergrenze p.1 p.2 < BezugeG.Ruhebezug.untergrenze p.1 then
    some (BezugeG.Ruhebezug.untergrenze p.1) else none

/-- Befund (Leerlauf, § 26 Abs 3 Z 2 BezG): Ohne Kürzung hebt die Untergrenze von 48 % des Bezuges den Ruhebezug bei keiner Dienstzeit an (60 % von 80 % sind 48 %; der Anspruch besteht ab zehn Jahren,
    das Modell rechnet auch darunter mit mindestens 60 %, `BezugeG.Ruhebezug.prozent_grenzen`). Das gilt nur für den Fall ohne Kürzung nach § 26 Abs 4; bei vorzeitigem Ruhebezug
    wirkt sie (siehe `befund_bezg_lesart`). Der Satz sagt, dass die Regel im Modell hier nichts anordnet, nicht, dass das Gesetz sie umsonst enthält. *Ausgewiesen:* folgt aus `BezugeG.Ruhebezug.untergrenze_ohne_wirkung`. -/
theorem befund_bezg_untergrenze : Leerlauf untergrenzeRegel := by
  rintro ⟨bezug, monate⟩
  have h := BezugeG.Ruhebezug.untergrenze_ohne_wirkung bezug monate
  have h' : ¬ BezugeG.Ruhebezug.ruhebezugOhneUntergrenze bezug monate < BezugeG.Ruhebezug.untergrenze bezug :=
    Nat.not_lt.mpr h
  simp [untergrenzeRegel, h']

/-! ## Das Register -/

/-- Die belegten Einträge: Eintrag, Aussage und Beweis. -/
def belegte : List BelegterEintrag :=
  [ ⟨{ art := .mehrdeutigkeit, titel := "Vignette: „ab dem 1. Dezember 2026 zur Benützung […] berechtigen“ wörtlich oder als Beginn der Gültigkeit",
       normen := ["BStMG § 11 (NOR40272738)", "BStMG § 12 (NOR40282979)"], modul := "BStMG.Vignette",
       satz := "AustrianLawLean.Befunde.Register.befund_vignette", offenesRecht := none }, _, befund_vignette⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "KSchG § 3 Abs 1: „zwölf Monaten und 14 Tagen“, erst die Monate oder erst die Tage",
       normen := ["KSchG § 3 (NOR40204682)"], modul := "KSchG.Ruecktritt",
       satz := "AustrianLawLean.Befunde.Register.befund_kschg3", offenesRecht := some "https://offenesrecht.at/#/code/befund/1" }, _, befund_kschg3⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "ZustG § 26 Abs 2: „dritter Werktag“ mit oder ohne Samstag",
       normen := ["ZustG § 26 (NOR40096041)", "ZustG § 35 (NOR40211388)"], modul := "ZustG.Zustellung",
       satz := "AustrianLawLean.Befunde.Register.befund_zustg26", offenesRecht := some "https://offenesrecht.at/#/code/befund/2" }, _, befund_zustg26⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "ZustG § 10 Abs 1: Zustellfiktion „zwei Wochen nach Übergabe“ bei Sonntag, Samstag oder Feiertag",
       normen := ["ZustG § 10 (NOR40192229)", "AVG § 33 (NOR40254631)"], modul := "ZustG.Uebersendung",
       satz := "AustrianLawLean.Befunde.Register.befund_zustg10", offenesRecht := some "https://offenesrecht.at/#/code/befund/3" }, _, befund_zustg10⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "PStG § 28 Abs 1: Todesanzeige „am folgenden Werktag“, Samstag mit oder ohne",
       normen := ["PStG 2013 § 28 (NOR40257133)"], modul := "PStG.Anzeige",
       satz := "AustrianLawLean.Befunde.Register.befund_pstg28", offenesRecht := none }, _, befund_pstg28⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "BezG § 26 Abs 3 und 4: Untergrenze des Ruhebezugs vor oder nach der Kürzung",
       normen := ["BezG § 26 (NOR40058631)"], modul := "BezugeG.Ruhebezug",
       satz := "AustrianLawLean.Befunde.Register.befund_bezg_lesart", offenesRecht := none }, _, befund_bezg_lesart⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "ZustG § 13 Abs 1 und 3: angeordnete andere Person und Vertreter einer juristischen Person (Ersetzung zuerst oder Empfänger zuerst)",
       normen := ["ZustG § 13 (NOR40096028)", "ZustG § 2 (NOR40249210)"], modul := "ZustG.Empfaenger",
       satz := "AustrianLawLean.Befunde.Register.befund_zustg13", offenesRecht := some "https://offenesrecht.at/#/code/befund/4" }, _, befund_zustg13⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "StGB § 19 Abs 3: Ersatzfreiheitsstrafe bei ungerader Zahl von Tagessätzen, abrunden oder aufrunden",
       normen := ["StGB § 19 (NOR40105966)"], modul := "StGB.Ersatzfreiheitsstrafe",
       satz := "AustrianLawLean.Befunde.Register.befund_stgb19", offenesRecht := some "https://offenesrecht.at/#/code/befund/5" }, _, befund_stgb19⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "AVG § 73 Abs 3: Tag des Einlangens des Devolutionsantrags in der Entscheidungsfrist mitgezählt oder nicht",
       normen := ["AVG § 73 (NOR40205611)", "AVG § 32 (NOR12063019)"], modul := "AVG.Entscheidungsfrist",
       satz := "AustrianLawLean.Befunde.Register.befund_avg73", offenesRecht := some "https://offenesrecht.at/#/code/befund/6" }, _, befund_avg73⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "StGB § 33 Abs 2: „vorsätzliche“ nur für die Abschnittsdelikte oder auch für die sonstige Gewalttat",
       normen := ["StGB § 33 (NOR40281260)", "StGB § 33 bis 31. 12. 2019 (NOR40177249)", "StGB § 39a (NOR40217844)"], modul := "StGB.Erschwerungsgruende",
       satz := "AustrianLawLean.Befunde.Register.befund_stgb33", offenesRecht := some "https://offenesrecht.at/#/code/befund/7" }, _, befund_stgb33⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "ZustG § 25 Abs 1: öffentliche Bekanntmachung, Zustellung am Tag des Fristendes oder am Tag danach",
       normen := ["ZustG § 25 (NOR40148261)", "AVG § 32 (NOR12063019)"], modul := "ZustG.OeffentlicheBekanntmachung",
       satz := "AustrianLawLean.Befunde.Register.befund_zustg25", offenesRecht := some "https://offenesrecht.at/#/code/befund/8" }, _, befund_zustg25⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "StGB § 50 Abs 2: „In den Fällen der Z 1 bis 2“ ohne Z 2a, Bewährungshilfe anzuordnen oder von ihr abzusehen (geklärt durch OGH 11 Os 154/17g)",
       normen := ["StGB § 50 (NOR40105130)", "StGB § 52 (NOR40105132)"], modul := "StGB.Bewaehrungshilfe",
       satz := "AustrianLawLean.Befunde.Register.befund_stgb50", offenesRecht := some "https://offenesrecht.at/#/code/befund/9" }, _, befund_stgb50⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "ABGB § 219 Abs 1: „oder“ der Ausschlussgründe Abbaubetrieb und gewerbliche Nutzung, alternativ oder kumulativ",
       normen := ["ABGB § 219 (NOR40193013)", "ABGB § 218 (NOR40193012)"], modul := "ABGB.MuendelsichereLiegenschaften",
       satz := "AustrianLawLean.Befunde.Register.befund_abgb219", offenesRecht := some "https://offenesrecht.at/#/code/befund/10" }, _, befund_abgb219⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "ABGB § 345: Eindringen, heimliches Einschleichen und Verwandeln als Alternativen oder zusammen",
       normen := ["ABGB § 345 (NOR12018071)", "ABGB § 1464 (NOR12019210)"], modul := "ABGB.UnechterBesitz",
       satz := "AustrianLawLean.Befunde.Register.befund_abgb345", offenesRecht := some "https://offenesrecht.at/#/code/befund/11" }, _, befund_abgb345⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "ABGB § 413: „Überhaupt“ und die Uferbefestigung, Erlaubnis nötig oder nicht (geklärt durch OGH 1 Ob 31/79)",
       normen := ["ABGB § 413 (NOR12018141)", "WRG 1959 § 41 (NOR12141176)"], modul := "ABGB.Uferbefestigung",
       satz := "AustrianLawLean.Befunde.Register.befund_abgb413", offenesRecht := some "https://offenesrecht.at/#/code/befund/12" }, _, befund_abgb413⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "ABGB § 1468: „und“ und „oder wenn“, ob die dreißigjährige Frist bei ordentlichen Büchern immer einen Eintrag auf den Namen ausschließt",
       normen := ["ABGB § 1468 (NOR12019214)", "ABGB § 1470 (NOR12019216)"], modul := "ABGB.ErsitzungDreissigJahre",
       satz := "AustrianLawLean.Befunde.Register.befund_abgb1468", offenesRecht := some "https://offenesrecht.at/#/code/befund/13" }, _, befund_abgb1468⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "ABGB § 1084 Satz 2: „bey dem Kaufe auf die Probe angenommene Zeitraum“, seit § 1082 keine gesetzliche Probezeit mehr nennt (gesetzte Frist oder Leerlauf)",
       normen := ["ABGB § 1084 (NOR12018813)", "ABGB § 1082 (NOR40070128)", "ABGB § 1082 bis 31. 12. 2006 (NOR12018811)"], modul := "ABGB.BessererKaeufer",
       satz := "AustrianLawLean.Befunde.Register.befund_abgb1084", offenesRecht := some "https://offenesrecht.at/#/code/befund/14" }, _, befund_abgb1084⟩,
    ⟨{ art := .mehrdeutigkeit, titel := "KSchG § 27g Abs 1: Kaution bei Sozialhilfe, 300 Euro an Stelle des Monatsentgelts oder zusätzlich zu ihm",
       normen := ["KSchG § 27g (NOR40050347)"], modul := "KSchG.Heimvertrag",
       satz := "AustrianLawLean.Befunde.Register.befund_kschg27g", offenesRecht := some "https://offenesrecht.at/#/code/befund/15" }, _, befund_kschg27g⟩,
  ⟨{ art := .mehrdeutigkeit, titel := "EStG § 45 Abs 1: 300-Euro-Grenze vor oder nach dem Abrunden",
       normen := ["EStG 1988 § 45 Abs 1 (NOR40174045)"], modul := "AustrianLawLean/EStG/Veranlagungsverfahren.lean",
       satz := "AustrianLawLean.Befunde.Register.befund_estg45", offenesRecht := some "https://offenesrecht.at/#/code/befund/16" }, _, befund_estg45⟩,
  ⟨{ art := .mehrdeutigkeit, titel := "EStG § 33 Abs 7 lit b: Partnergrenze des Kindermehrbetrags bei mehreren Kindern",
       normen := ["EStG 1988 § 33 Abs 7 (NOR40279893)"], modul := "AustrianLawLean/EStG/Absetzbetraege.lean",
       satz := "AustrianLawLean.Befunde.Register.befund_estg33abs7", offenesRecht := some "https://offenesrecht.at/#/code/befund/17" }, _, befund_estg33abs7⟩,
  ⟨{ art := .mehrdeutigkeit, titel := "EStG § 35 Abs 1: Pflegegeld einer anderen Person und Freibetrag",
       normen := ["EStG 1988 § 35 Abs 1 (NOR40274878)"], modul := "AustrianLawLean/EStG/Belastung.lean",
       satz := "AustrianLawLean.Befunde.Register.befund_estg35", offenesRecht := some "https://offenesrecht.at/#/code/befund/18" }, _, befund_estg35⟩,
  ⟨{ art := .toterVerweis, titel := "EStG § 10 Abs 5 verweist auf Abs 7 Z 2",
       normen := ["EStG 1988 § 10 Abs 5 und 7 (NOR40279887)"], modul := "AustrianLawLean/EStG/LohnsteuerkarteVerweise.lean",
       satz := "AustrianLawLean.Befunde.Register.befund_estg10", offenesRecht := some "https://offenesrecht.at/#/code/befund/19" }, _, befund_estg10⟩,
  ⟨{ art := .mehrdeutigkeit, titel := "EStG § 11 Abs 1 Z 2: angebrochene Monate im Rumpfwirtschaftsjahr",
       normen := ["EStG 1988 § 11 Abs 1 Z 2 (NOR40254893)"], modul := "AustrianLawLean/EStG/Gewinnfreibetrag.lean",
       satz := "AustrianLawLean.Befunde.Register.befund_estg11", offenesRecht := some "https://offenesrecht.at/#/code/befund/20" }, _, befund_estg11⟩,
  ⟨{ art := .mehrdeutigkeit, titel := "EStG § 17 Abs 3a Z 5: Gleichstand im Mischbetrieb",
       normen := ["EStG 1988 § 17 Abs 3a Z 5 (NOR40279889)"], modul := "AustrianLawLean/EStG/Pauschalierung.lean",
       satz := "AustrianLawLean.Befunde.Register.befund_estg17", offenesRecht := some "https://offenesrecht.at/#/code/befund/21" }, _, befund_estg17⟩,
  ⟨{ art := .mehrdeutigkeit, titel := "EStG § 22 Z 1 lit a: Stipendien, Freigrenze oder Freibetrag",
       normen := ["EStG 1988 § 22 Z 1 (NOR40254896)"], modul := "AustrianLawLean/EStG/Einkunftsarten.lean",
       satz := "AustrianLawLean.Befunde.Register.befund_estg22", offenesRecht := some "https://offenesrecht.at/#/code/befund/22" }, _, befund_estg22⟩,
  ⟨{ art := .mehrdeutigkeit, titel := "EStG § 27 Abs 7: Deckel von 15 000 Euro",
       normen := ["EStG 1988 § 27 Abs 7 (NOR40278425)"], modul := "AustrianLawLean/EStG/Kapitalertraege.lean",
       satz := "AustrianLawLean.Befunde.Register.befund_estg27", offenesRecht := some "https://offenesrecht.at/#/code/befund/23" }, _, befund_estg27⟩,
  ⟨{ art := .mehrdeutigkeit, titel := "EStG § 33a: Höchststeuersatz-Grenzbetrag im Volumen der kalten Progression",
       normen := ["EStG 1988 § 33a Abs 2 und 6 (NOR40247560)"], modul := "AustrianLawLean/EStG/Tarifstellen.lean",
       satz := "AustrianLawLean.Befunde.Register.befund_estg33a", offenesRecht := some "https://offenesrecht.at/#/code/befund/24" }, _, befund_estg33a⟩,
  ⟨{ art := .toterVerweis, titel := "EStG § 54 Abs 2 verweist auf die frühere Umrechnung in § 66 Abs 1",
       normen := ["EStG 1988 § 54 Abs 2 (NOR12049949)"], modul := "AustrianLawLean/EStG/LohnsteuerkarteVerweise.lean",
       satz := "AustrianLawLean.Befunde.Register.befund_estg54", offenesRecht := some "https://offenesrecht.at/#/code/befund/25" }, _, befund_estg54⟩,
  ⟨{ art := .toterVerweis, titel := "EStG § 49 Abs 1 verweist auf § 48 Abs 3",
       normen := ["EStG 1988 § 49 Abs 1 (NOR12051431)"], modul := "AustrianLawLean/EStG/LohnsteuerkarteVerweise.lean",
       satz := "AustrianLawLean.Befunde.Register.befund_estg49", offenesRecht := some "https://offenesrecht.at/#/code/befund/26" }, _, befund_estg49⟩,
  ⟨{ art := .toterVerweis, titel := "EStG § 57 Abs 4 verweist auf § 62 Abs 1",
       normen := ["EStG 1988 § 57 Abs 4 (NOR12056912)"], modul := "AustrianLawLean/EStG/LohnsteuerkarteVerweise.lean",
       satz := "AustrianLawLean.Befunde.Register.befund_estg57", offenesRecht := some "https://offenesrecht.at/#/code/befund/27" }, _, befund_estg57⟩,
  ⟨{ art := .toterVerweis, titel := "EStG § 58 Abs 1 und 3 verweisen auf § 57 Abs 4 BAO",
       normen := ["EStG 1988 § 58 Abs 1 und 3 (NOR12051435)"], modul := "AustrianLawLean/EStG/LohnsteuerkarteVerweise.lean",
       satz := "AustrianLawLean.Befunde.Register.befund_estg58", offenesRecht := some "https://offenesrecht.at/#/code/befund/28" }, _, befund_estg58⟩,
  ⟨{ art := .toterVerweis, titel := "EStG § 72 Abs 2 verweist auf aufgehobenes und entfallenes Recht",
       normen := ["EStG 1988 § 72 Abs 2 (NOR12051440)"], modul := "AustrianLawLean/EStG/LohnsteuerkarteVerweise.lean",
       satz := "AustrianLawLean.Befunde.Register.befund_estg72", offenesRecht := some "https://offenesrecht.at/#/code/befund/29" }, _, befund_estg72⟩,
  ⟨{ art := .toterVerweis, titel := "EStG § 73 Abs 2 verweist auf § 62 Abs 2",
       normen := ["EStG 1988 § 73 Abs 2 (NOR12052255)"], modul := "AustrianLawLean/EStG/LohnsteuerkarteVerweise.lean",
       satz := "AustrianLawLean.Befunde.Register.befund_estg73", offenesRecht := some "https://offenesrecht.at/#/code/befund/30" }, _, befund_estg73⟩,
  ⟨{ art := .toterVerweis, titel := "EStG § 74 verweist auf § 48 Abs 3 und § 57 Abs 4 BAO",
       normen := ["EStG 1988 § 74 Abs 2 und 5 (NOR12050395)"], modul := "AustrianLawLean/EStG/LohnsteuerkarteVerweise.lean",
       satz := "AustrianLawLean.Befunde.Register.befund_estg74", offenesRecht := some "https://offenesrecht.at/#/code/befund/31" }, _, befund_estg74⟩,
  ⟨{ art := .toterVerweis, titel := "EStG § 75 Abs 1 verweist auf die frühere Umrechnung in § 66 Abs 1",
       normen := ["EStG 1988 § 75 Abs 1 (NOR12049977)"], modul := "AustrianLawLean/EStG/LohnsteuerkarteVerweise.lean",
       satz := "AustrianLawLean.Befunde.Register.befund_estg75", offenesRecht := some "https://offenesrecht.at/#/code/befund/32" }, _, befund_estg75⟩,
  ⟨{ art := .mehrdeutigkeit, titel := "EStG § 69 Abs 3: 20 % der Lohnsteuer",
       normen := ["EStG 1988 § 69 Abs 3 (NOR40254910)"], modul := "AustrianLawLean/EStG/LohnsteuerBesondere.lean",
       satz := "AustrianLawLean.Befunde.Register.befund_estg69", offenesRecht := some "https://offenesrecht.at/#/code/befund/33" }, _, befund_estg69⟩,
    ⟨{ art := .widerspruch, titel := "Kollisionsregeln, je für sich angewandt: lex posterior gegen lex specialis, lex superior gegen lex posterior (Widerspruch zwischen Metaregeln, nicht zwischen Normen)",
       normen := ["ABGB § 9 (NOR12017699)", "B-VG Art 44 (NOR40045767)"], modul := "Grundlagen.Stufenbau",
       satz := "AustrianLawLean.Befunde.Register.befund_kollisionsregeln", offenesRecht := none }, _, befund_kollisionsregeln⟩,
    ⟨{ art := .toterVerweis, titel := "EPG § 19 Abs 2 Z 4 verweist auf § 5 Abs 1 Z 3, die seit 1. August 2025 nicht mehr besteht (nur für Partnerschaften ab diesem Tag leer)",
       normen := ["EPG § 19 (NOR40270620)", "EPG § 5 (NOR40270619)", "EPG § 5 alte Fassung (NOR40199482)", "EPG § 45 (NOR40270621)"], modul := "EPG.Nichtigkeit",
       satz := "AustrianLawLean.Befunde.Register.befund_epg_verweis", offenesRecht := none }, _, befund_epg_verweis⟩,
    ⟨{ art := .schwellenfehler, titel := "Werbeabgabe: Freigrenze von 10 000 Euro, ein Cent mehr Entgelt senkt das Netto um 499,99 Euro (Lesart der Freigrenze)",
       normen := ["WerbeAbgG 2000 § 4 (NOR40218376)"], modul := "WerbeAbgG.Abgabe",
       satz := "AustrianLawLean.Befunde.Register.befund_werbeabgabe", offenesRecht := none }, _, befund_werbeabgabe⟩,
    ⟨{ art := .luecke, titel := "WTBG § 127 Abs 3: ersatzweise Untersagung hat für genau 25 000 Euro Geldbuße keine Dauer",
       normen := ["WTBG 2017 § 127 (NOR40252060)"], modul := "WTBG.Disziplinar",
       satz := "AustrianLawLean.Befunde.Register.befund_wtbg_luecke", offenesRecht := none }, _, befund_wtbg_luecke⟩,
    ⟨{ art := .leerlauf, titel := "BezG § 26 Abs 3 Z 2: Untergrenze von 48 % hebt den Ruhebezug ohne Kürzung nie an",
       normen := ["BezG § 26 (NOR40058631)"], modul := "BezugeG.Ruhebezug",
       satz := "AustrianLawLean.Befunde.Register.befund_bezg_untergrenze", offenesRecht := none }, _, befund_bezg_untergrenze⟩ ]

/-- Das Register: die Einträge ohne die Beweise. -/
def register : List Eintrag := belegte.map (·.eintrag)

/-- **Satz:** Jeder Eintrag des Registers ist belegt: Seine Aussage ist bewiesen. Das ist wörtlich das, was „formal belegt“ bei Offenes Recht heißt, hier mit dem Beweis als Feld des Eintrags. (*Ausgewiesen:* Entfaltung von `BelegterEintrag`.) -/
theorem register_belegt : ∀ b ∈ belegte, b.aussage := fun b _ => b.beleg

/-- Das Register hat 41 Einträge. -/
theorem register_laenge : register.length = 41 := by decide

/-- Die Arten im Register: 27 Mehrdeutigkeiten, 10 tote Verweise, je ein Widerspruch, ein Schwellenfehler, eine Lücke und ein Leerlauf; Redundanz und Zirkelverweis kommen nicht vor. -/
theorem register_arten :
    (register.filter (·.art == .mehrdeutigkeit)).length = 27 ∧
    (register.filter (·.art == .widerspruch)).length = 1 ∧
    (register.filter (·.art == .toterVerweis)).length = 10 ∧
    (register.filter (·.art == .schwellenfehler)).length = 1 ∧
    (register.filter (·.art == .luecke)).length = 1 ∧
    (register.filter (·.art == .leerlauf)).length = 1 ∧
    (register.filter (·.art == .redundanz)).length = 0 ∧
    (register.filter (·.art == .zirkelverweis)).length = 0 := by
  decide

/-- 33 Einträge hat Offenes Recht unabhängig gemeldet (Stand 28. 12. 2026); hier sind 24 davon Mehrdeutigkeiten und 9 Verweise ins Leere (Offenes Recht selbst zählt 26 und 7: Befund 25 und 32 führt es als
    Mehrdeutigkeit, nach der alten Fassung von § 66 Abs 1 sind es Verweise auf eine ausgewechselte Regel). -/
theorem register_offenes_recht :
    (register.filter (·.offenesRecht.isSome)).length = 33 ∧
    (register.filter (fun e => e.offenesRecht.isSome && e.art == .mehrdeutigkeit)).length = 24 ∧
    (register.filter (fun e => e.offenesRecht.isSome && e.art == .toterVerweis)).length = 9 := by
  decide

/-- Die Einträge zu Befund 14 und 15 von Offenes Recht nennen genau die Normen, auf die sich ihre Module stützen (bei Befund 14 auch die Fassung von § 1082 bis 2006, deren Wortlaut die Lesart A und B erst erklärt). -/
theorem register_normen_befund_14_15 :
    (register.filter (·.offenesRecht == some "https://offenesrecht.at/#/code/befund/14")).map (·.normen) =
      [["ABGB § 1084 (NOR12018813)", "ABGB § 1082 (NOR40070128)", "ABGB § 1082 bis 31. 12. 2006 (NOR12018811)"]] ∧
    (register.filter (·.offenesRecht == some "https://offenesrecht.at/#/code/befund/15")).map (·.normen) =
      [["KSchG § 27g (NOR40050347)"]] := by
  decide

/-- Jeder Eintrag nennt mindestens eine Norm (mit Dokumentnummer) und hat einen Satznamen. -/
theorem register_vollstaendig :
    register.all (fun e => !e.normen.isEmpty && !e.satz.isEmpty && !e.modul.isEmpty) = true := by
  decide

end AustrianLawLean.Befunde.Register
