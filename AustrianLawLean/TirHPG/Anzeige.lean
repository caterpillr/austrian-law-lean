import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Heim- und Pflegeleistungsgesetz (THPG): Anzeigen, Untersagung und Strafen (§ 4, § 14 Abs 4 und 6, § 49 THPG)

Fassung: RIS, Landesrecht Tirol, Gesamte Rechtsvorschrift für Heim- und Pflegeleistungsgesetz, Tiroler, Fassung vom 21. Dezember 2026
(CC BY 4.0). Gesetzesnummer `20000318`, StF LGBl Nr 23/2005. Dokumentnummern: § 4 `LTI40051085`, § 14 `LTI40051090`, § 49 `LTI40051106`.

Zitate (wörtlich nach dem RIS-Text):
* **§ 4 THPG:** „Wer beabsichtigt, den Betrieb eines Heimes aufzunehmen, hat dies der Landesregierung schriftlich spätestens sechs Monate vor dem Zeitpunkt der beabsichtigten Betriebsaufnahme anzuzeigen.“
* **§ 14 Abs 4 THPG:** „Die Landesregierung hat den Betrieb eines Heimes mit Bescheid zur Gänze oder teilweise zu untersagen, soweit eine Gefährdung des Lebens oder der Gesundheit der Heimbewohner oder eine erhebliche Beeinträchtigung der sonstigen durch dieses Gesetz geschützten Interessen der Heimbewohner festgestellt worden ist und Aufträge zur Mängelbehebung nach Abs. 3 nicht zielführend scheinen oder solchen Aufträgen nicht fristgerecht entsprochen worden ist.“
* **§ 14 Abs 6 THPG:** „Der Heimträger hat der Landesregierung die geplante Einstellung des Betriebes eines Heimes sowie einen beabsichtigten Trägerwechsel mindestens vier Monate vor dem jeweils beabsichtigten Zeitpunkt schriftlich anzuzeigen.“
* **§ 49 Abs 3 THPG:** „Wer die Verschwiegenheitspflicht nach § 10 verletzt oder dem Verbot der Geschenkannahme nach § 12 zuwiderhandelt, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 2.000,– Euro zu bestrafen.“
* **§ 49 Abs 1 THPG:** „Wer ein Heim betreibt, ohne dies nach § 4 der Landesregierung schriftlich zu melden, oder ein Heim trotz Untersagung des Betriebes nach § 14 Abs. 4 betreibt, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 10.000,– Euro zu bestrafen.“
* **§ 49 Abs 2 THPG:** „Wer es entgegen § 14 Abs. 6 unterlässt, die geplante Einstellung des Betriebes eines Heimes oder einen geplanten Trägerwechsel rechtzeitig schriftlich anzuzeigen, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 5.000, - Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Die Fristen „sechs Monate“ und „vier Monate vor“ rechnet das Modell mit `Datum.plusMonate`: die Anzeige ist rechtzeitig,
    wenn der Tag der Anzeige, um die Monate verlängert, nicht nach dem Zeitpunkt liegt. Am Monatsende gilt die Klemmregel.
(2) Ob eine Meldung „nach § 4 … zu melden“ war, wenn sie zu spät kam, sagt der Text nicht ausdrücklich. Das Modell gibt diese
    Frage als Wertung (`gemeldet`) ein: Ist sie offen, bleibt die Strafbarkeit offen.
(3) Die Gefährdung, die erhebliche Beeinträchtigung und das Nichtzielführen der Aufträge sind Wertungen (Eingaben); das Modell entscheidet sie nicht.
(5) Rückwärtsfristen (§ 4, § 14 Abs 6) rechnet das Modell ohne Verschiebung auf einen freien Tag. Was am Samstag oder Sonntag des Fristendes gilt, ist nicht entschieden; die Beispiele legen dafür kein Ergebnis fest, soweit der Text offen lässt.
(4) § 49 nennt nur Höchstbeträge („bis zu“). Eine Mindeststrafe steht nicht im Text, und das Modell setzt keine.

## Rechtsprechung

Abgefragt im RIS (Stichwort „Heimgesetz“, Stand 21. Dezember 2026). Einschlägig: LVwG Tirol, LVwG-2019/41/1610-20 vom 27. Januar 2020, ECLI:AT:LVWGTI:2020:LVwG.2019.41.1610.20. Die Entscheidung bestätigt eine Untersagung nach § 14 Abs 4 THPG bei einem Heim, dessen Betriebsaufnahme nicht angezeigt war (Stichwort ‚keine Meldung der Betriebsaufnahme‘), und stellt die Gefährdung der Bewohner fest. Die Revision wies der VwGH mit Beschluss vom 2. April 2020, Ra 2020/10/0038-4, zurück. Sie ist eine Quelle, kein Rechtssatz; zu den Fristen des § 4 und des § 14 Abs 6 trifft sie keine Aussage. Weitere Tiroler Erkenntnisse der Trefferliste (LVwG-2020/41/1424-5, LVwG-2020/45/1425-4, LVwG-2020/13/1534-2) sind nicht gelesen.

## Befunde

* **Sechs Monate vor der Betriebsaufnahme (`thpg_anzeige_monatsende`):** Die Klemmregel am Monatsende ist eine Lesart (Annahme 1).
* **Vier Monate vor einer Einstellung oder einem Trägerwechsel (`vier_monate_grenze`).**
* **Untersagung nur bei Gefährdung oder erheblicher Beeinträchtigung (`untersagung_nie_ohne_grund`):** Ohne eine festgestellte Alternative (Gefährdung oder erhebliche Beeinträchtigung) ist die Untersagung nie geboten. Offen bleibt sie, wenn die Feststellung offen ist (`untersagung_offen`).
* **Strafbarkeit ohne Meldung hängt an einer offenen Meldung (`ohne_meldung_offen`):** Ob eine verspätete Meldung als Meldung nach § 4 gilt, sagt der Text nicht (Annahme 2).
* **Höchstbeträge 10 000, 5 000 und 2 000 Euro, keine Mindeststrafe (`thpg_strafrahmen_grenzen`).**

## Nicht modelliert

Das Betriebsleitbild (§ 5), die Benützungsbewilligung als Vorlagepflicht nach § 4 (nur im Wortlaut genannt), die Mängelbeseitigung nach § 14 Abs 3 als Vorstufe der Untersagung, der Trägerwechsel als eigener Vorgang nach § 14 Abs 6 (nur die Frist), und der Strafvollzug (Verwaltungsstrafverfahren).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4, § 14 Abs 4 und 6, § 49 Abs 1 bis 3 THPG (Landesrecht Tirol) | `thpg_anzeige_monatsende`, `vier_monate_grenze`, `ohne_meldung_offen`, `untersagung_nie_ohne_grund`, `thpg_strafrahmen_grenzen`

namespace AustrianLawLean.TirHPG.Anzeige

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-! ## Anzeige der Betriebsaufnahme (§ 4) -/

/-- § 4: Die Anzeige der Betriebsaufnahme ist rechtzeitig, wenn der Tag der Anzeige um sechs Monate verlängert (Annahme 1)
    nicht nach dem Tag der beabsichtigten Betriebsaufnahme liegt. Rückwärtsfrist ohne Verschiebung auf freie Tage (Annahme 5). -/
def betriebsaufnahmeAnzeigeRechtzeitig (anzeige beginn : Datum) : Bool :=
  (anzeige.plusMonate 6).toTag ≤ beginn.toTag

/-- **Monatsende:** Eine Anzeige am 31. August 2026 reicht sechs Monate weit bis zum 28. Februar 2027 (die Klemmregel, weil der
    Februar keinen 31. hat). Am 28. Februar 2027 beginnen ist rechtzeitig angezeigt, am 27. Februar 2027 nicht. -/
theorem thpg_anzeige_monatsende :
    betriebsaufnahmeAnzeigeRechtzeitig ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩ = true ∧
      betriebsaufnahmeAnzeigeRechtzeitig ⟨2026, 8, 31⟩ ⟨2027, 2, 27⟩ = false := by
  decide

/-! ## Einstellung und Trägerwechsel (§ 14 Abs 6) -/

/-- § 14 Abs 6: Die geplante Einstellung oder der Trägerwechsel ist mindestens vier Monate vor dem Zeitpunkt anzuzeigen (Annahme 1). -/
def anzeigeAbs14Abs6Rechtzeitig (anzeige zeitpunkt : Datum) : Bool :=
  (anzeige.plusMonate 4).toTag ≤ zeitpunkt.toTag

/-- **Grenze vier Monate:** Eine Anzeige am 1. April 2026 reicht für den Zeitpunkt 1. August 2026, nicht für den 31. Juli 2026. -/
theorem vier_monate_grenze :
    anzeigeAbs14Abs6Rechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 8, 1⟩ = true ∧
      anzeigeAbs14Abs6Rechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 7, 31⟩ = false := by
  decide

/-! ## Untersagung des Betriebes (§ 14 Abs 4) -/

/-- § 14 Abs 4: Der Betrieb ist mit Bescheid zu untersagen, soweit eine Gefährdung des Lebens oder der Gesundheit (`gefaehrdung`)
    oder eine erhebliche Beeinträchtigung der sonstigen geschützten Interessen (`beeintraechtigung`) festgestellt ist und die
    Aufträge zur Mängelbehebung nicht zielführend scheinen oder nicht fristgerecht erfüllt wurden (`auftraegeNichtZielfuehrend`,
    `auftraegeNichtErfuellt`). Kleene-Logik. Die Teiluntersagung („zur Gänze oder teilweise“) ist nicht getrennt modelliert. -/
def untersagungGeboten (gefaehrdung beeintraechtigung auftraegeNichtZielfuehrend auftraegeNichtErfuellt : Wertung) : Wertung :=
  und (oder gefaehrdung beeintraechtigung) (oder auftraegeNichtZielfuehrend auftraegeNichtErfuellt)

/-- **Ohne beide Alternativen nie:** Sind weder die Gefährdung noch die erhebliche Beeinträchtigung festgestellt, ist die Untersagung
    nicht geboten, gleich wie die Aufträge ausgehen. -/
theorem untersagung_nie_ohne_grund (z e : Wertung) : untersagungGeboten .nein .nein z e = .nein := by
  cases z <;> cases e <;> rfl

/-- **Offen bleibt offen:** Ist eine Alternative festgestellt, aber offen, ob die Aufträge scheitern, ist die Untersagung offen;
    sind die Aufträge nicht zielführend, genügt die Gefährdung. -/
theorem untersagung_offen : untersagungGeboten .ja .nein .nein .offen = .offen ∧
    untersagungGeboten .ja .nein .ja .offen = .ja := by
  decide

/-! ## Strafbarkeit nach § 49 Abs 1 und 2 -/

/-- § 49 Abs 1 erste Alternative: Ein Heim, das ohne Meldung nach § 4 betrieben wird, ist strafbar. `betrieb`: Tatsache,
    `gemeldet`: Wertung, ob die Meldung nach § 4 erfolgt ist (Annahme 2). -/
def strafbarOhneMeldung (betrieb : Bool) (gemeldet : Wertung) : Wertung :=
  if betrieb then nicht gemeldet else .nein

/-- **Offene Meldung bleibt offen:** Hängt die Strafbarkeit an einer offenen Frage der Meldung, ist sie offen, und ohne Betrieb ist
    sie nie gegeben. -/
theorem ohne_meldung_offen :
    strafbarOhneMeldung true .offen = .offen ∧ strafbarOhneMeldung false .offen = .nein ∧
      strafbarOhneMeldung true .nein = .ja ∧ strafbarOhneMeldung true .ja = .nein := by
  decide

/-- Das Heim wird trotz Untersagung nach § 14 Abs 4 betrieben (§ 49 Abs 1 zweite Alternative). -/
def strafbarTrotzUntersagung (betrieb : Bool) (untersagt : Wertung) : Wertung :=
  if betrieb then untersagt else .nein

/-! ## Strafrahmen (§ 49) -/

/-- Die Verwaltungsübertretungen des § 49 THPG. -/
inductive Ueberschreitung where
  /-- § 49 Abs 1 erste Alternative: Betrieb ohne Meldung nach § 4. -/
  | ohneMeldung
  /-- § 49 Abs 1 zweite Alternative: Betrieb trotz Untersagung nach § 14 Abs 4. -/
  | trotzUntersagung
  /-- § 49 Abs 2: die geplante Einstellung oder der Trägerwechsel wird nicht rechtzeitig angezeigt (§ 14 Abs 6). -/
  | einstellungNichtAngezeigt
  /-- § 49 Abs 3: Verletzung der Verschwiegenheitspflicht nach § 10. -/
  | verschwiegenheit
  /-- § 49 Abs 3: Zuwiderhandlung gegen das Verbot der Geschenkannahme nach § 12. -/
  | geschenkannahme

/-- Der Betrieb trotz Untersagung (§ 49 Abs 1 zweite Alternative): nur bei festgestellter Untersagung. -/
theorem trotz_untersagung_beispiele :
    strafbarTrotzUntersagung false .ja = .nein ∧ strafbarTrotzUntersagung true .nein = .nein ∧
      strafbarTrotzUntersagung true .offen = .offen := by
  decide

/-- Der Höchstbetrag der Geldstrafe in Euro (nur „bis zu“, keine Mindeststrafe, Annahme 4). -/
def hoechstbetragEuro : Ueberschreitung → Nat
  | .ohneMeldung => 10000
  | .trotzUntersagung => 10000
  | .einstellungNichtAngezeigt => 5000
  | .verschwiegenheit => 2000
  | .geschenkannahme => 2000

/-- **Strafrahmen:** Die Höchstbeträge nach § 49 Abs 1, 2 und 3. Die schwersten Übertretungen sind die des Abs 1. -/
theorem thpg_strafrahmen_grenzen :
    hoechstbetragEuro .ohneMeldung = 10000 ∧ hoechstbetragEuro .trotzUntersagung = 10000 ∧
      hoechstbetragEuro .einstellungNichtAngezeigt = 5000 ∧
      hoechstbetragEuro .verschwiegenheit = 2000 ∧ hoechstbetragEuro .geschenkannahme = 2000 := by
  decide

end AustrianLawLean.TirHPG.Anzeige
