import AustrianLawLean.GSpG.Gluecksspielabgabe
import AustrianLawLean.Grundlagen.Abgabenarten
import AustrianLawLean.Grundlagen.Bundesland

/-!
# Zuschläge der Länder und Landesabgaben auf Glücksspiel und Wetten

Fassung: RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. Bundesrecht: FAG 2024 § 15 (`NOR40258543`), GSpG § 57 Abs 3 und 4 (`NOR40282765`, idF BGBl. I Nr. 128/2026 seit 29. Dezember 2026; Sätze unverändert, die Video-Lotterie-Terminals
stehen nicht mehr in Abs 3 und 4, unter alter Konzession gilt das frühere Recht bis 31. Dezember 2028, § 60 Abs 57; siehe `GSpG.Gluecksspielabgabe`). Landesrecht (je Land eine Tabelle; die Suche im
RIS war nicht erschöpfend, siehe „Nicht modelliert“): Wien `LWI40002425` (Wiener Bundesautomaten- und VLT-Zuschlagsabgabengesetz § 1), `LWI40018000` (Wiener Wettterminalabgabegesetz § 3, ab 1. März 2026), `LWI40011485` (Wiener
Glücksspielautomatenabgabegesetz § 1); Burgenland `LBG40011472` und `LBG40011473` (Gesetzesnummer 20000810); Kärnten `LKT40020913` und `LKT40009808` (K-WZG, Gesetzesnummer 20000258); Steiermark `LST40019466` (Steiermärkisches BA-VLT-Zuschlagsgesetz),
`LST40036623` (Wettterminalabgabegesetz 2018, § 3 ab 1. September 2026) und `LST40022248` (bis 31. August 2026); Tirol `LTI40039464` und `LTI40039465` (Tiroler Zuschlagsabgabegesetz), `LTI40044611` (Tiroler Vergnügungssteuergesetz 2017 § 2);
Niederösterreich `LNO40005222` (NÖ Spielautomatengesetz 2011 § 14), `LNO40039522` (§ 16); Oberösterreich `LOO40011206` und `LOO40024212` (Oö. Glücksspielautomatengesetz §§ 21 und 22), `LOO40026446` (Oö. Lustbarkeitsabgabegesetz 2015 § 2);
Salzburg `LSB40029812` (Salzburger Glücksspielautomatengesetz 2026 § 66) und `LSB40030492` (Salzburger VLT-Zuschlagsabgabegesetz § 1); Vorarlberg `LVB40041059` (Wettterminal- und Glücksspielgeräteabgabegesetz § 4) und `LVB40041074`
(Gemeindevergnügungssteuergesetz § 6). Eine künftige Fassung ist für keine dieser Normen kundgemacht (Abfrage mit Zukunftsdatum, auch Landesrecht ist so abfragbar, liefert nichts Neues; Oberösterreich § 22 in der Fassung LGBl. Nr. 58/2023, Dokumentnummer `LOO40024212`, die ältere Fassung ist mit 13. Juli 2023 außer Kraft getreten).

Zitate:
* **§ 15 Abs 2 FAG 2024:** „Das Ausmaß der Zuschläge darf 150 % zur Bundesautomaten- und VLT-Abgabe nicht übersteigen und ist durch den Landesgesetzgeber sowohl hinsichtlich der Höhe als auch allfälliger Anteile der Gemeinden für alle Steuertatbestände
  eines Landes einheitlich festzulegen.“
* **Wien, § 1 Zuschlagsabgabengesetz:** „Das Land Wien erhebt für Ausspielungen, an denen die Teilnahme vom Gebiet des Landes Wien aus erfolgt, einen Zuschlag zur Bundesautomaten- und VLT-Abgabe in Höhe von 150% der Stammabgabe des Bundes.“
* **Burgenland, § 1:** „Zur Bundesautomaten- und VLT-Abgabe wird für Ausspielungen, an denen die Teilnahme vom Gebiet des Landes Burgenland aus erfolgt, ein Zuschlag in Höhe von 150 % der Stammabgabe des Bundes erhoben.“ § 2 Abs 1: „Der Ertrag aus dem Zuschlag wird
  zwischen dem Land und den Gemeinden wie folgt geteilt: 50 % Land Burgenland 50 % Gemeinden“
* **Kärnten, § 1 K-WZG:** „Zur Bundesautomaten- und Video-Lotterie-Terminal-Abgabe (Bundesautomaten- und VLT-Abgabe) nach § 57 Abs. 4 des Glücksspielgesetzes, BGBl. Nr. 620/1989, zuletzt in der Fassung BGBl. I Nr. 50/2025, wird für Ausspielungen, an denen die
  Teilnahme vom Gebiet des Landes Kärnten aus erfolgt, ein Zuschlag in der Höhe 150 v. H. der Stammabgabe des Bundes erhoben.“ § 2 Abs 1: „Der Abgabenertrag wird zwischen dem Land und den Gemeinden wie folgt geteilt: 1. 70 v. H. Land, 2. 30 v. H. Gemeinden.“
* **Steiermark, § 1 BA-VLT-Zuschlagsgesetz:** „Für Ausspielungen mit Glückspielautomaten gemäß § 5 Glückspielgesetz (GSpG) und für elektronische Lotterien über Video-Lotterie-Terminals gemäß § 14 GSpG, an denen die Teilnahme vom Gebiet des Landes Steiermark aus
  erfolgt, wird das Ausmaß des Zuschlags zur Bundesautomaten- und VLT-Abgabe (§ 57 Abs. 4 GSpG) mit 150 % festgelegt.“
* **Tirol, § 1 Zuschlagsabgabegesetz:** „Zur Bundesautomaten- und VLT-Abgabe nach § 57 Abs. 4 des Glücksspielgesetzes, BGBl. Nr. 620/1989, zuletzt geändert durch das Gesetz BGBl. I Nr. 118/2015, wird für Ausspielungen, an denen die Teilnahme von Tirol aus erfolgt,
  ein Zuschlag in der Höhe von 150 v. H. der Stammabgabe des Bundes erhoben.“ § 2 Abs 1: „Der Ertrag aus dem Zuschlag wird zwischen dem Land Tirol und den Gemeinden im Verhältnis von 75 v. H. zu 25 v. H. geteilt.“
* **Niederösterreich, § 14 NÖ Spielautomatengesetz 2011:** „Das Land Niederösterreich erhebt für Ausspielungen mit Glücksspielautomaten und für elektronische Lotterien mit Video-Lotterie-Terminals, an denen die Teilnahme vom Gebiet des Landes Niederösterreich aus erfolgt, einen
  Landeszuschlag zur Bundesautomaten- und VLT-Abgabe in Höhe von 150 % der Stammabgabe des Bundes.“ § 16 Abs 1: „Der Landeszuschlag zur Bundesautomaten- und VLT-Abgabe wird zwischen dem Land und den Gemeinden geteilt.“ (die Anteile setzt eine Verordnung der Landesregierung fest, § 17)
* **Oberösterreich, § 21 Oö. Glücksspielautomatengesetz:** „Das Land Oberösterreich erhebt für Ausspielungen mit Glücksspielautomaten und für elektronische Lotterien mit Video-Lotterie-Terminals, an denen die Teilnahme vom Gebiet des Landes Oberösterreich aus erfolgt, einen Landeszuschlag
  in Höhe von 150 % der Bundesautomaten- und VLT-Abgabe gemäß § 57 Abs. 4 Glücksspielgesetz.“ § 22 Abs 1: „Der Ertrag aus dem Zuschlag wird zwischen dem Land und den Gemeinden im Verhältnis von 60 : 40 geteilt.“
* **Salzburg, § 66 Salzburger Glücksspielautomatengesetz 2026:** „Für Ausspielungen mit Glücksspielautomaten in Automatensalons wird ein Zuschlag in der Höhe von 150 % des auf das Bundesland Salzburg entfallenden Aufkommens aus der Stammabgabe des Bundes (Bundesautomatenabgabe; § 57 Abs. 4 GSpG) erhoben.“
  § 1 Salzburger VLT-Zuschlagsabgabegesetz: „Das Land Salzburg erhebt für elektronische Lotterien über Video-Lotterie-Terminals – VLT, an denen die Teilnahme vom Bundesland Salzburg aus erfolgt, zur VLT-Abgabe (§ 57 Abs. 4 GSpG) einen Zuschlag in der Höhe von 150 % der Stammabgabe des Bundes.“
* **Wien, § 3 Abs 1 Wettterminalabgabegesetz:** „Die Abgabe für das Halten von Wettterminals beträgt je Wettterminal und begonnenem Kalendermonat 525 Euro.“
* **Wien, § 1 Glücksspielautomatenabgabegesetz:** „Die Steuer beträgt je Apparat und begonnenem Kalendermonat 1.400 €.“ (für Spielapparate, für die keine Bewilligung oder Konzession nach den §§ 5, 14 oder 21 GSpG erteilt wurde)
* **Steiermark, § 3 Wettterminalabgabegesetz 2018:** ab 1. September 2026 „Die Abgabe beträgt 350 Euro je Wettterminal und Kalendermonat, in dem der Wettterminal aufgestellt oder betrieben wird.“ (`LST40036623`); bis 31. August 2026 „Die Abgabe beträgt € 175.- je
  Wettterminal und Kalendermonat, in dem der Wettterminal aufgestellt oder betrieben wird.“ (`LST40022248`)
* **Oberösterreich, § 2 Oö. Lustbarkeitsabgabegesetz 2015:** „Für den Betrieb von Spielapparaten darf die Abgabe höchstens 69 Euro je Apparat für jeden angefangenen Kalendermonat der Aufstellung, in Betriebsstätten mit mehr als acht solchen Apparaten jedoch
  höchstens 103 Euro je Apparat für jeden angefangenen Kalendermonat betragen.“ Abs 2: „Für den Betrieb von Wettterminals darf die Abgabe höchstens 343 Euro je Apparat für jeden angefangenen Kalendermonat der Aufstellung betragen.“
* **Vorarlberg, § 4 Wettterminal- und Glücksspielgeräteabgabegesetz:** „Die Abgabe für das Aufstellen oder den Betrieb von Wettterminals beträgt für jedes einzelne Wettterminal 700 Euro für jeden angefangenen Kalendermonat, in dem das Wettterminal betrieben oder aufgestellt wird. Die Abgabe für das Aufstellen oder den Betrieb von Glücksspielgeräten beträgt für jedes einzelne Glücksspielgerät 1.000 Euro für jeden angefangenen Kalendermonat, in dem das Glücksspielgerät aufgestellt oder betrieben wird.“
* **Vorarlberg, § 6 Abs 1 Gemeindevergnügungssteuergesetz:** „Die Steuer für jedes einzelne Wettterminal darf höchstens 700 Euro und für jedes einzelne Glücksspielgerät höchstens 1.000 Euro im Kalendermonat betragen.“
* **Tirol, § 2 Vergnügungssteuergesetz 2017:** Abs 4 „Die Steuer ist erst ab drei Geräten in der selben Betriebsstätte zu entrichten.“ Abs 5 „Die Steuer kann für jeden angefangenen Monat festgesetzt werden wie folgt: a) für das Aufstellen von Spielautomaten nach Abs. 2 lit. a wie
  […] Video-Spielautomaten und dergleichen mit höchstens 50,- Euro je Automat; b) für das Aufstellen von Spielautomaten nach Abs. 2 lit. b und von Glücksspielautomaten mit höchstens 700,- Euro je Automat; c) für das Aufstellen von Geräten nach Abs. 4 mit höchstens 300,- Euro je Gerät.“
  Abs 6 „Die im Abs. 5 lit. a und b angeführten Sätze können um bis zu 100 v. H. erhöht werden, wenn mehr als drei Automaten bzw. Geräte aufgestellt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GSpG §57" --gericht Vwgh --text` (siehe `GSpG.Gluecksspielabgabe`): keine Entscheidung zur Höhe der Landeszuschläge oder der Pauschalabgaben gelesen; zu den Landesabgaben selbst wurde die Rechtsprechung der Landesverwaltungsgerichte
und des VfGH nicht abgefragt.

## Befunde

* **Alle Länder mit gefundenem Gesetz verlangen den Höchstsatz von 150 %, keines mehr (`zuschlag_hoechstens_150`):** Wien, Burgenland, Kärnten, Steiermark, Tirol, Niederösterreich, Oberösterreich und Salzburg erheben 150 % der Bundesautomaten- und VLT-Abgabe (Salzburg in zwei Gesetzen, für Automaten in Automatensalons und für Video-Lotterie-Terminals; im Wortlaut bezieht sich Salzburg auf das auf Salzburg entfallende Aufkommen aus der Stammabgabe); das FAG 2024 erlaubt höchstens 150 % (§ 15 Abs 2). Das Land legt einen
  einheitlichen Wert für alle Steuertatbestände fest; das Modell kennt je Land genau einen Wert (`zuschlagLage`).
* **Der bewilligte Automat bleibt auch mit Landeszuschlag billiger als der ohne Bewilligung (`gesamtlast_unter_abs3`):** Die Bundesautomaten- und VLT-Abgabe von 11 vH (ab 2026) mit 150 % Zuschlag ergibt 27,5 vH, unter den 30 vH des Abs 3; in den Fassungen mit 10 vH sind es 25 vH. Für 10 000 Euro
  um die Umsatzsteuer verminderte Jahresbruttospieleinnahmen: 1 100 Euro Bundesabgabe plus 1 650 Euro Zuschlag (150 %) gleich 2 750 Euro in Wien (`wien_beispiel`).
* **Der Zuschlag sinkt nie, wenn die Stammabgabe steigt (`zuschlag_monoton_stamm`), und Stammabgabe plus Zuschlag betragen höchstens das Zweieinhalbfache der Stammabgabe (`zuschlag_hoechstens_gesamt`, aus `Grundlagen.Abgabenarten`).**
* **Der Ertrag wird zwischen Land und Gemeinden geteilt, Burgenland 50 zu 50, Oberösterreich 60 zu 40, Kärnten 70 zu 30, Tirol 75 zu 25 (`teilung_summe`):** Die Anteile ergeben immer 100 vH; die Gemeinden erhalten den Rest, es geht kein Cent verloren (`teilung_verliert_nichts`). Niederösterreich teilt, nennt die Anteile in § 16 aber nicht (Verordnung der Landesregierung, § 17).
* **Die Steiermark hat ihre Wettterminalabgabe am 1. September 2026 von 175 auf 350 Euro verdoppelt (`stmk_satz_sprung`):** je Wettterminal und Kalendermonat; in Wien sind es 525 Euro, für ein Wettterminal im Jahr 6 300 Euro (`wien_wettterminal_jahr`).
* **Das Halten eines Automaten ohne Bewilligung kostet in Wien 1 400 Euro je Apparat und Monat (`wien_automat_beispiel`).**
* **Gemeindeabgaben haben Höchstsätze, die das Landesgesetz setzt (`gemeindeSatzZulaessig`):** Oberösterreich 69 Euro je Spielapparat, ab mehr als acht Apparaten in der Betriebsstätte 103 Euro (`ooe_grenze_acht`), Wettterminals 343 Euro; Vorarlberg 700 Euro je Wettterminal und 1 000 Euro je Glücksspielgerät (als Höchstsatz der Gemeinden; daneben erhebt das Land Vorarlberg eine eigene Abgabe in genau dieser Höhe, `satzVbgLand`);
  Tirol Spielautomat (lit a) 50 Euro, Spielautomat (lit b) und Glücksspielautomat 700 Euro, Wettterminal 300 Euro, die ersten Sätze bei mehr als drei Automaten in einer organisatorischen Einheit um bis zu 100 vH höher (`tirol_hoechst_beispiel`).

**Annahmen:** (1) Der Zuschlag ist ein Prozentsatz der (gerundeten) Stammabgabe, auf volle Cent abgerundet (`Grundlagen.Abgabenarten.zuschlagCent`; das Landesgesetz regelt die Rundung nicht, Annahme aus dem Modul der Zuschläge). (2) Die Stammabgabe ist die Bundesautomaten- und VLT-Abgabe nach § 57 Abs 4 GSpG
für den Abrechnungszeitraum (`GSpG.Gluecksspielabgabe.ergebnis`). (3) Die Pauschalabgaben rechnen je Gerät und begonnenem Kalendermonat; die Zahl der begonnenen Monate ist Eingabe. (4) Die Höchstsätze der Gemeinden sind Obergrenzen; die tatsächlichen Sätze setzen die Gemeinden
durch Verordnung oder Beschluss (Eingabe). (5) Die Steiermark hat zum 1. September 2026 die Fassung gewechselt (Monat 202609); `satzStmk` prüft den Monat.
(6) *Tirol: Die Steuer „ab drei Geräten“ gilt für alle Geräte oder erst für die ab dem dritten.* Wortlaut: § 2 Abs 4 Tiroler Vergnügungssteuergesetz 2017: „Die Steuer ist erst ab drei Geräten in der selben Betriebsstätte zu entrichten.“ (`LTI40044611`). Der Satz sagt nicht, ob bei drei Geräten die Steuer für alle drei oder nur für das dritte anfällt. Das Modell nimmt als Hauptlesart an: Ab drei Geräten sind alle Geräte der Betriebsstätte steuerpflichtig (`tirolWettterminalSteuer`); Gegenlesart: nur die Geräte ab dem dritten (`tirolWettterminalAbDrittem`). Die Gegenlesart ist nie höher (`tirol_lesarten_unterschied`). Keine Rechtsprechung gelesen.

## Nicht modelliert

* Landeszuschlag in Vorarlberg: im RIS (Suche nicht erschöpfend) kein Landesgesetz mit einem Zuschlag zur Bundesautomaten- und VLT-Abgabe gefunden; das Modell sagt deshalb `keinLandesgesetzGefunden`, nicht „kein Zuschlag“. Das Oö. Glücksspielautomatenabgabegesetz (nur vom 23. Februar bis 4. Mai 2011 in Kraft) wurde vom Oö. Glücksspielautomatengesetz abgelöst, dessen § 21 den
  Zuschlag regelt. Die Anteile der Gemeinden in Salzburg, Steiermark und Wien und die Verordnung der NÖ Landesregierung nach § 17 NÖ Spielautomatengesetz 2011 sind nicht gelesen.
* Die Valorisierung der Wiener Wettterminalabgabe (§ 3 Abs 2 und 3: Verbraucherpreisindex 2020, Schwelle 3 %, aufgerundet auf 10 Cent) und die jährliche Inflationsanpassung der steirischen Wettterminalabgabe (§ 3 Abs 2: Verbraucherpreisindex 2010, auf volle 10 Euro).
* Die Landesabgaben auf Wetten und Wettterminals der übrigen Länder und die Vergnügungssteuern der Gemeinden im Einzelnen (Beschlüsse und Verordnungen der Gemeinden); Wettterminals nach den Landeswettgesetzen; die Zuweisung zu Land und Gemeinden im Einzelnen (Verwendung des Ertrags, Verteilungsschlüssel).
* Die Frage, ob das FAG die Steuerhoheit (Steuererfindungsrecht) für Wettterminalabgaben überhaupt gewährt (siehe `Grundlagen.Abgabenarten`), und Unionsrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15 Abs 2 FAG 2024, Zuschläge und Pauschalabgaben der Länder (Wien, Burgenland, Kärnten, Steiermark, Tirol, Niederösterreich, Oberösterreich, Salzburg, Vorarlberg) | `zuschlag_hoechstens_150`, `zuschlag_monoton_stamm`, `wien_beispiel`, `gesamtlast_unter_abs3`, `teilung_verliert_nichts`, `teilung_summe`, `wien_wettterminal_jahr`, `wien_automat_beispiel`, `stmk_satz_sprung`, `ooe_grenze_acht`, `tirol_lesarten_unterschied`

namespace AustrianLawLean.GSpG.Landesabgaben

open AustrianLawLean.GSpG.Gluecksspielabgabe
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Abgabenarten

/-! ## Zuschläge zur Bundesautomaten- und VLT-Abgabe (§ 15 FAG 2024) -/

/-- Die Lage des Zuschlags in einem Land: die Höhe in Prozent der Stammabgabe, oder im RIS (Suche nicht erschöpfend) wurde kein geltendes Landesgesetz mit Höhe gefunden. Ein Land legt einen Wert für alle Steuertatbestände fest (§ 15 Abs 2 FAG). -/
inductive Zuschlag where
  /-- Die Höhe in Prozent der Stammabgabe des Bundes. -/
  | prozent (p : Nat)
  /-- Kein geltendes Landesgesetz mit Höhe gefunden (nicht: kein Zuschlag). -/
  | keinLandesgesetzGefunden
  deriving DecidableEq, Repr

/-- Der Zuschlag je Land nach dem gelesenen Landesrecht (Stand 7. Dezember 2026). -/
def zuschlagLage : Bundesland → Zuschlag
  | .wien => .prozent 150
  | .burgenland => .prozent 150
  | .kaernten => .prozent 150
  | .steiermark => .prozent 150
  | .tirol => .prozent 150
  | .niederoesterreich => .prozent 150
  | .oberoesterreich => .prozent 150
  | .salzburg => .prozent 150
  | .vorarlberg => .keinLandesgesetzGefunden

/-- Befund: Jeder gefundene Landeszuschlag hält die Grenze des § 15 Abs 2 FAG 2024 ein (höchstens 150 %), und alle gefundenen liegen genau an der Grenze. -/
theorem zuschlag_hoechstens_150 (l : Bundesland) (p : Nat) (h : zuschlagLage l = .prozent p) :
    zuschlagZulaessig p = true ∧ p = 150 := by
  cases l <;> simp_all [zuschlagLage, zuschlagZulaessig]

/-- Befund: Der Zuschlag sinkt nie, wenn die Stammabgabe steigt (bei gleichem Prozentsatz; schwach monoton, wegen des Abrundens kann er gleich bleiben). -/
theorem zuschlag_monoton_stamm (a a' p : Nat) (h : a ≤ a') : zuschlagCent a p ≤ zuschlagCent a' p := by
  unfold zuschlagCent
  exact Nat.div_le_div_right (Nat.mul_le_mul_right p h)

/-- Der Zuschlag eines Landes in Cent aus der Stammabgabe `stammCent` (Abs 1 der Landesgesetze); `none`, wo kein Landesgesetz gefunden ist. -/
def landeszuschlagCent (l : Bundesland) (stammCent : Nat) : Option Nat :=
  match zuschlagLage l with
  | .prozent p => some (zuschlagCent stammCent p)
  | .keinLandesgesetzGefunden => none

/-- Die Bundesautomaten- und VLT-Abgabe (Stammabgabe, § 57 Abs 4 GSpG) aus den Jahresbruttospieleinnahmen des Zeitraums; 0, wenn die Rechnung keine Abgabe ergibt (nur bei `bundesautomatenVlt` der Fall abgabe). -/
def stammabgabeCent (f : Fassung) (einsaetzeCent gewinneCent ustProzent : Nat) : Nat :=
  match ergebnis f { art := .bundesautomatenVlt, einsaetzeCent := einsaetzeCent, gewinneCent := gewinneCent } ustProzent with
  | .abgabe c => c
  | _ => 0

/-- Beispiel (Nicht-Leerheit): Wien erhebt auf 1 100 Euro Stammabgabe (Einsätze 50 000 Euro, Gewinne 38 000 Euro, Umsatzsteuer 20 vH) einen Zuschlag von 1 650 Euro, zusammen 2 750 Euro (27,5 vH der netto-Jahresbruttospieleinnahmen von 10 000 Euro); in Vorarlberg ist kein
    Landesgesetz gefunden. -/
theorem wien_beispiel :
    stammabgabeCent .ab2026 5000000 3800000 20 = 110000 ∧ landeszuschlagCent .wien 110000 = some 165000 ∧
    stammabgabeCent .ab2026 5000000 3800000 20 + 165000 = 275000 ∧ landeszuschlagCent .vorarlberg 110000 = none := by
  decide

/-- Befund: Auch mit 150 % Landeszuschlag bleibt der Automat mit Bewilligung billiger als der ohne (Abs 3, 30 vH): in jeder Fassung ist `(100 + 150) * Satz Abs 4 < 100 * 30 vH` in Promille gerechnet (27,5 gegen 30 vH ab 2026, 25 gegen 30 vH davor). -/
theorem gesamtlast_unter_abs3 (f : Fassung) : (100 + 150) * satzAbs4 f < 100 * satzAbs3 := by
  cases f <;> decide

/-! ## Ertragsteilung zwischen Land und Gemeinden -/

/-- Die Teilung des Ertrags des Zuschlags nach dem gelesenen Landesrecht. -/
inductive Teilung where
  /-- Das Land erhält den Anteil `landProzent` in vH, die Gemeinden den Rest. -/
  | landGemeinden (landProzent : Nat)
  /-- Der Ertrag wird geteilt, die Anteile stehen im gelesenen Text nicht (Niederösterreich § 16 Abs 1). -/
  | anteileNichtImText
  /-- Aus dem gelesenen Landesrecht nicht bekannt. -/
  | nichtBekannt
  deriving DecidableEq, Repr

/-- Die Teilung je Land (Burgenland 50 zu 50, Oberösterreich 60 zu 40, Kärnten 70 zu 30, Tirol 75 zu 25). -/
def teilung : Bundesland → Teilung
  | .burgenland => .landGemeinden 50
  | .oberoesterreich => .landGemeinden 60
  | .kaernten => .landGemeinden 70
  | .tirol => .landGemeinden 75
  | .niederoesterreich => .anteileNichtImText
  | _ => .nichtBekannt

/-- Der Landesanteil am Ertrag in Cent (abgerundet), der Gemeindeanteil ist der Rest. -/
def landAnteilCent (ertragCent landProzent : Nat) : Nat := ertragCent * landProzent / 100

/-- Der Gemeindeanteil in Cent: der Rest nach dem Landesanteil. -/
def gemeindenAnteilCent (ertragCent landProzent : Nat) : Nat := ertragCent - landAnteilCent ertragCent landProzent

/-- Befund: Landes- und Gemeindeanteil ergeben genau den Ertrag, es geht kein Cent verloren (für Anteile bis 100 vH). -/
theorem teilung_verliert_nichts (e p : Nat) (h : p ≤ 100) : landAnteilCent e p + gemeindenAnteilCent e p = e := by
  unfold gemeindenAnteilCent landAnteilCent
  have h1 : e * p ≤ e * 100 := Nat.mul_le_mul_left e h
  omega

/-- Befund: Die Anteile ergeben in allen bekannten Teilungen 100 vH (Land plus Gemeinden). Beispiel: 1 000 Euro Ertrag, Burgenland 500 zu 500, Oberösterreich 600 zu 400, Kärnten 700 zu 300, Tirol 750 zu 250. -/
theorem teilung_summe :
    teilung .burgenland = .landGemeinden 50 ∧ teilung .kaernten = .landGemeinden 70 ∧ teilung .tirol = .landGemeinden 75 ∧
    landAnteilCent 100000 50 = 50000 ∧ gemeindenAnteilCent 100000 50 = 50000 ∧
    landAnteilCent 100000 60 = 60000 ∧ gemeindenAnteilCent 100000 60 = 40000 ∧ teilung .oberoesterreich = .landGemeinden 60 ∧
    landAnteilCent 100000 70 = 70000 ∧ gemeindenAnteilCent 100000 70 = 30000 ∧
    landAnteilCent 100000 75 = 75000 ∧ gemeindenAnteilCent 100000 75 = 25000 ∧
    teilung .niederoesterreich = .anteileNichtImText ∧ teilung .wien = .nichtBekannt := by
  decide

/-! ## Pauschalabgaben je Gerät und Kalendermonat -/

/-- Eine Pauschalabgabe je Gerät und begonnenem Kalendermonat (Cent): `satzCent` mal Geräte mal Monate (Annahme 3). -/
def pauschale (satzCent geraete monate : Nat) : Nat := satzCent * geraete * monate

/-- Wien, § 3 Abs 1 Wettterminalabgabegesetz: 525 Euro je Wettterminal und begonnenem Kalendermonat (ab 1. März 2026, ohne Valorisierung). -/
def satzWienWettterminal : Nat := 52500

/-- Wien, § 1 Glücksspielautomatenabgabegesetz: 1 400 Euro je Apparat und begonnenem Kalendermonat, wenn keine Bewilligung oder Konzession nach §§ 5, 14 oder 21 GSpG erteilt wurde. -/
def satzWienAutomat : Nat := 140000

/-- Steiermark, § 3 Wettterminalabgabegesetz 2018: 175 Euro bis 31. August 2026, 350 Euro ab 1. September 2026 (Monat 202609), je Wettterminal und Kalendermonat (ohne Inflationsanpassung). -/
def satzStmk (m : Monat) : Nat := if m < 202609 then 17500 else 35000

/-- Beispiel: In Wien kostet ein Wettterminal im Jahr 6 300 Euro (12 Monate zu 525 Euro), zwei Terminals 12 600 Euro. -/
theorem wien_wettterminal_jahr :
    pauschale satzWienWettterminal 1 12 = 630000 ∧ pauschale satzWienWettterminal 2 12 = 1260000 := by
  decide

/-- Beispiel: Ein Automat ohne Bewilligung in Wien: ein Monat 1 400 Euro, ein Jahr 16 800 Euro. -/
theorem wien_automat_beispiel :
    pauschale satzWienAutomat 1 1 = 140000 ∧ pauschale satzWienAutomat 1 12 = 1680000 := by
  decide

/-- Befund: Die Steiermark hat den Satz am 1. September 2026 verdoppelt; er sinkt nie. -/
theorem stmk_satz_sprung :
    satzStmk 202608 = 17500 ∧ satzStmk 202609 = 35000 ∧ satzStmk 202609 = 2 * satzStmk 202608 ∧
    (∀ m m' : Nat, m ≤ m' → satzStmk m ≤ satzStmk m') := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  intro m m' h
  unfold satzStmk
  by_cases h1 : m < 202609 <;> by_cases h2 : m' < 202609 <;> simp [h1, h2] <;> omega

/-! ## Höchstsätze der Gemeindeabgaben -/

/-- Ein Satz der Gemeinde ist zulässig, wenn er den Höchstsatz des Landesgesetzes nicht übersteigt. -/
def gemeindeSatzZulaessig (hoechstCent satzCent : Nat) : Bool := decide (satzCent ≤ hoechstCent)

/-- Oö. Lustbarkeitsabgabegesetz 2015 § 2 Abs 1: höchstens 69 Euro je Spielapparat und angefangenem Kalendermonat, in Betriebsstätten mit mehr als acht Apparaten höchstens 103 Euro (Cent). -/
def hoechstOoeSpielapparat (apparateInBetriebsstaette : Nat) : Nat := if 8 < apparateInBetriebsstaette then 10300 else 6900

/-- Oö. Lustbarkeitsabgabegesetz 2015 § 2 Abs 2: höchstens 343 Euro je Wettterminal und angefangenem Kalendermonat (Cent). -/
def hoechstOoeWettterminal : Nat := 34300

/-- Vorarlberg, § 4 Wettterminal- und Glücksspielgeräteabgabegesetz: Die Landesabgabe beträgt 700 Euro je Wettterminal und angefangenem Kalendermonat (Cent). -/
def satzVbgLand : Nat := 70000

/-- Vorarlberg, § 4 Wettterminal- und Glücksspielgeräteabgabegesetz: Die Landesabgabe beträgt 1 000 Euro je Glücksspielgerät und angefangenem Kalendermonat (Cent). -/
def satzVbgLandGeraet : Nat := 100000

/-- Vorarlberg, § 6 Abs 1 Gemeindevergnügungssteuergesetz: höchstens 700 Euro je Wettterminal im Kalendermonat (Cent). -/
def hoechstVbgWettterminal : Nat := 70000

/-- Vorarlberg, § 6 Abs 1: höchstens 1 000 Euro je Glücksspielgerät im Kalendermonat (Cent). -/
def hoechstVbgGluecksspielgeraet : Nat := 100000

/-- Die Gerätearten des Tiroler Vergnügungssteuergesetzes 2017 § 2 Abs 5. -/
inductive TirolGeraet where
  /-- Abs 5 lit a: Spielautomat nach Abs 2 lit a (Unterhaltung, Video-Spielautomat). -/
  | spielautomatA
  /-- Abs 5 lit b: Spielautomat nach Abs 2 lit b. -/
  | spielautomatB
  /-- Abs 5 lit b: Glücksspielautomat. -/
  | gluecksspielautomat
  /-- Abs 5 lit c: Wettterminal oder Eingabegerät nach Abs 4. -/
  | wettterminal
  deriving DecidableEq, Repr

/-- Tirol, § 2 Abs 5 und 6: Höchstsatz je Gerät und angefangenem Monat in Cent: 50, 700, 700 und 300 Euro; die Sätze der lit a und b (also Spielautomaten und Glücksspielautomaten) können um bis zu 100 vH erhöht werden, wenn mehr als drei Automaten in einer organisatorischen Einheit der
    Betriebsstätte aufgestellt werden (Abs 6); die Wettterminals (lit c) nicht. -/
def hoechstTirol (g : TirolGeraet) (geraeteInBetriebsstaette : Nat) (organisatorischeEinheit : Bool) : Nat :=
  let basis := match g with
    | .spielautomatA => 5000
    | .spielautomatB => 70000
    | .gluecksspielautomat => 70000
    | .wettterminal => 30000
  if g != .wettterminal && organisatorischeEinheit && 3 < geraeteInBetriebsstaette then 2 * basis else basis

/-- Beispiel (Nicht-Leerheit): Tiroler Höchstsätze ohne und mit Erhöhung; das Wettterminal wird nie erhöht. -/
theorem tirol_hoechst_beispiel :
    hoechstTirol .spielautomatA 2 false = 5000 ∧ hoechstTirol .spielautomatA 4 true = 10000 ∧
    hoechstTirol .gluecksspielautomat 4 false = 70000 ∧ hoechstTirol .gluecksspielautomat 4 true = 140000 ∧
    hoechstTirol .wettterminal 10 true = 30000 ∧ gemeindeSatzZulaessig (hoechstTirol .spielautomatA 4 true) 10001 = false := by
  decide

/-- Beispiel: Oö. Grenze bei acht und neun Apparaten, 69 gegen 103 Euro; Vorarlberger und Oö. Wettterminals. -/
theorem ooe_grenze_acht :
    hoechstOoeSpielapparat 8 = 6900 ∧ hoechstOoeSpielapparat 9 = 10300 ∧
    gemeindeSatzZulaessig (hoechstOoeSpielapparat 8) 7000 = false ∧ gemeindeSatzZulaessig (hoechstOoeSpielapparat 9) 7000 = true ∧
    gemeindeSatzZulaessig hoechstOoeWettterminal 34300 = true ∧ gemeindeSatzZulaessig hoechstOoeWettterminal 34301 = false ∧
    gemeindeSatzZulaessig hoechstVbgWettterminal satzVbgLand = true ∧ pauschale satzVbgLandGeraet 1 12 = 1200000 ∧ gemeindeSatzZulaessig hoechstVbgGluecksspielgeraet 100001 = false := by
  decide

/-- Befund: Der Höchstsatz je Spielapparat in Oberösterreich steigt mit der Zahl der Apparate in der Betriebsstätte nie an der Grenze zurück: Mit mehr Apparaten ist der Höchstsatz nie niedriger. -/
theorem ooe_hoechst_monoton (a b : Nat) (h : a ≤ b) : hoechstOoeSpielapparat a ≤ hoechstOoeSpielapparat b := by
  unfold hoechstOoeSpielapparat
  by_cases h1 : 8 < a <;> by_cases h2 : 8 < b <;> simp [h1, h2] <;> omega

/-- Tirol, § 2 Abs 4 (Hauptlesart): Ab drei Geräten in derselben Betriebsstätte sind alle Geräte steuerpflichtig; darunter keines. `satzCent` je Gerät und Monat. -/
def tirolWettterminalSteuer (geraete satzCent : Nat) : Nat := if geraete < 3 then 0 else geraete * satzCent

/-- Tirol, § 2 Abs 4 (Gegenlesart): Nur die Geräte ab dem dritten sind steuerpflichtig. -/
def tirolWettterminalAbDrittem (geraete satzCent : Nat) : Nat := (geraete - 2) * satzCent

/-- Befund (Lesart): Die Lesarten unterscheiden sich bei drei Geräten (drei Mal gegen einmal der Satz); die Gegenlesart ist nie höher als die Hauptlesart. Bei zwei Geräten zahlt nach der Hauptlesart niemand. -/
theorem tirol_lesarten_unterschied :
    tirolWettterminalSteuer 2 30000 = 0 ∧ tirolWettterminalSteuer 3 30000 = 90000 ∧ tirolWettterminalAbDrittem 3 30000 = 30000 ∧
    (∀ g s : Nat, g ≥ 3 → tirolWettterminalAbDrittem g s ≤ tirolWettterminalSteuer g s) := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  intro g s hg
  unfold tirolWettterminalAbDrittem tirolWettterminalSteuer
  have h1 : ¬ g < 3 := by omega
  simp only [h1, ite_false]
  exact Nat.mul_le_mul_right s (by omega)

end AustrianLawLean.GSpG.Landesabgaben
