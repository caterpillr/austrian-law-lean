import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Heimrecht.Rueckfrist

/-!
# Tiroler Heim- und Pflegeleistungsgesetz (THPG): Anzeigen, Untersagung und Strafen (§ 4, § 14 Abs 4 und 6, § 49 THPG)

Fassung: RIS, Landesrecht Tirol, Gesamte Rechtsvorschrift für Heim- und Pflegeleistungsgesetz, Tiroler, Fassung vom 21. Dezember 2026
(CC BY 4.0). Gesetzesnummer `20000318`, StF LGBl Nr 23/2005. Dokumentnummern: § 4 `LTI40051085`, § 14 `LTI40051090`, § 49 `LTI40051106`.

Zitate (wörtlich nach dem RIS-Text):
* **§ 4 THPG:** „Wer beabsichtigt, den Betrieb eines Heimes aufzunehmen, hat dies der Landesregierung schriftlich spätestens sechs Monate vor dem Zeitpunkt der beabsichtigten Betriebsaufnahme anzuzeigen.“
* **§ 14 Abs 4 THPG:** „Die Landesregierung hat den Betrieb eines Heimes mit Bescheid zur Gänze oder teilweise zu untersagen, soweit eine Gefährdung des Lebens oder der Gesundheit der Heimbewohner oder eine erhebliche Beeinträchtigung der sonstigen durch dieses Gesetz geschützten Interessen der Heimbewohner festgestellt worden ist und Aufträge zur Mängelbehebung nach Abs. 3 nicht zielführend scheinen oder solchen Aufträgen nicht fristgerecht entsprochen worden ist.“
* **§ 14 Abs 6 THPG:** „Der Heimträger hat der Landesregierung die geplante Einstellung des Betriebes eines Heimes sowie einen beabsichtigten Trägerwechsel mindestens vier Monate vor dem jeweils beabsichtigten Zeitpunkt schriftlich anzuzeigen.“
* **§ 49 Abs 3 THPG:** „Wer a) die Verschwiegenheitspflicht nach § 10 verletzt oder b) dem Verbot der Geschenkannahme nach § 12 zuwiderhandelt, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 2.000,– Euro zu bestrafen.“
* **§ 49 Abs 1 THPG:** „Wer a) ein Heim betreibt, ohne dies nach § 4 der Landesregierung schriftlich zu melden, oder b) ein Heim trotz Untersagung des Betriebes nach § 14 Abs. 4 betreibt, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 10.000,– Euro zu bestrafen.“
* **§ 49 Abs 2 THPG:** „Wer es entgegen § 14 Abs. 6 unterlässt, die geplante Einstellung des Betriebes eines Heimes oder einen geplanten Trägerwechsel rechtzeitig schriftlich anzuzeigen, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 5.000, - Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Die Fristen „sechs Monate“ und „vier Monate vor“ sind zurückberechnet (`Heimrecht/Rueckfrist`): Wo die Zählweisen (am
    Monatsende) oder ein freier Tag auseinandergehen, ist die Antwort offen.
(2) Ob eine Meldung „nach § 4 … zu melden“ war, wenn sie zu spät kam, sagt der Text nicht ausdrücklich. Das Modell gibt diese
    Frage als Wertung (`gemeldet`) ein: Ist sie offen, bleibt die Strafbarkeit offen.
(3) Die Gefährdung, die erhebliche Beeinträchtigung und das Nichtzielführen der Aufträge sind Wertungen (Eingaben); das Modell entscheidet sie nicht.
(4) § 49 nennt nur Höchstbeträge („bis zu“). Eine Mindeststrafe steht nicht im Text, und das Modell setzt keine.

## Rechtsprechung

Abgefragt im RIS (Stichwort ‚Heimgesetz‘, Stand 21. Dezember 2026). Einschlägig: LVwG Tirol, LVwG-2019/41/1610-20 vom 27. Januar 2020, ECLI:AT:LVWGTI:2020:LVwG.2019.41.1610.20. Die Entscheidung bestätigt eine Untersagung nach § 14 Abs 4 THPG bei einem Heim, dessen Betriebsaufnahme nicht angezeigt war (Stichwort ‚keine Meldung der Betriebsaufnahme‘), und stellt die Gefährdung der Bewohner fest. Die Revision wies der VwGH mit Beschluss vom 2. April 2020, Ra 2020/10/0038-4, zurück. Sie ist eine Quelle, kein Rechtssatz; zu den Fristen des § 4 und des § 14 Abs 6 trifft sie keine Aussage. Weitere Tiroler Erkenntnisse der Trefferliste (LVwG-2020/41/1424-5, LVwG-2020/45/1425-4, LVwG-2020/13/1534-2) sind nicht gelesen.

## Befunde

* **Sechs Monate vor der Betriebsaufnahme (`thpg_anzeige_monatsende`):** Am Monatsende gehen die Zählweisen auseinander; die Antwort ist dort offen.
* **Vier Monate vor einer Einstellung oder einem Trägerwechsel (`thpg_vier_monate_grenze`).**
* **Keine Untersagungspflicht nach § 14 Abs 4 ohne Gefährdung oder erhebliche Beeinträchtigung (`untersagung_nie_ohne_grund`).** Offen bleibt sie, wenn eine Feststellung oder das Scheitern der Aufträge offen ist (`untersagung_offen`, an Beispielen).
* **Strafbarkeit ohne Meldung hängt an einer offenen Meldung (`ohne_meldung_offen`):** Ob eine verspätete Meldung als Meldung nach § 4 gilt, sagt der Text nicht (Annahme 2).
* **Höchstbeträge 10 000, 5 000 und 2 000 Euro, keine Mindeststrafe (`thpg_strafrahmen_hoechstens`).**

## Nicht modelliert

Der nach § 4 anzuschließende Nachweis der Baubewilligung, das Betriebsleitbild (§ 5), die Benützungsbewilligung als Vorlagepflicht nach § 4 (nur im Wortlaut genannt), die Mängelbeseitigung nach § 14 Abs 3 als Vorstufe der Untersagung, der Trägerwechsel als eigener Vorgang nach § 14 Abs 6 (nur die Frist), und der Strafvollzug (Verwaltungsstrafverfahren).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4, § 14 Abs 4 und 6, § 49 Abs 1 bis 3 THPG (Landesrecht Tirol) | `thpg_anzeige_monatsende`, `thpg_vier_monate_grenze`, `ohne_meldung_offen`, `untersagung_nie_ohne_grund`, `thpg_strafrahmen_hoechstens`

namespace AustrianLawLean.TirHPG.Anzeige

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)
open AustrianLawLean.Heimrecht.Rueckfrist (rechtzeitig monateZurueck)

/-! ## Anzeige der Betriebsaufnahme (§ 4) -/

/-- § 4: Die Anzeige ist „spätestens sechs Monate vor“ der beabsichtigten Betriebsaufnahme zu erstatten, zurückberechnet
    (Annahme 1). -/
def betriebsaufnahmeAnzeigeRechtzeitig (anzeige beginn : Datum) : Wertung :=
  rechtzeitig (monateZurueck beginn 6).toTag anzeige.toTag (decide ((anzeige.plusMonate 6).toTag ≤ beginn.toTag))

/-- **Monatsende:** Für den Beginn am 28. Februar 2027 ist eine Anzeige am 31. August 2026 offen (vorwärts reicht sie, rückwärts
    wäre der 28. August der letzte Tag), eine am 28. August 2026 rechtzeitig, eine am 1. September 2026 verspätet. -/
theorem thpg_anzeige_monatsende :
    betriebsaufnahmeAnzeigeRechtzeitig ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩ = .offen ∧
      betriebsaufnahmeAnzeigeRechtzeitig ⟨2026, 8, 28⟩ ⟨2027, 2, 28⟩ = .ja ∧
      betriebsaufnahmeAnzeigeRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 2, 28⟩ = .nein := by
  decide +kernel

/-! ## Einstellung und Trägerwechsel (§ 14 Abs 6) -/

/-- § 14 Abs 6: Die geplante Einstellung oder der Trägerwechsel ist „mindestens vier Monate vor“ dem Zeitpunkt anzuzeigen,
    zurückberechnet (Annahme 1). -/
def anzeigeAbs14Abs6Rechtzeitig (anzeige zeitpunkt : Datum) : Wertung :=
  rechtzeitig (monateZurueck zeitpunkt 4).toTag anzeige.toTag (decide ((anzeige.plusMonate 4).toTag ≤ zeitpunkt.toTag))

/-- **Grenze vier Monate:** Eine Anzeige am 1. April 2026 reicht für den 1. August 2026 (ein Samstag; rückwärts gerechnet ist der
    1. April ein Werktag), nicht für den 31. Juli 2026. -/
theorem thpg_vier_monate_grenze :
    anzeigeAbs14Abs6Rechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 8, 1⟩ = .ja ∧
      anzeigeAbs14Abs6Rechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 7, 31⟩ = .nein := by
  decide +kernel

/-! ## Untersagung des Betriebes (§ 14 Abs 4) -/

/-- § 14 Abs 4: Der Betrieb ist mit Bescheid zu untersagen, soweit eine Gefährdung des Lebens oder der Gesundheit (`gefaehrdung`)
    oder eine erhebliche Beeinträchtigung der sonstigen geschützten Interessen (`beeintraechtigung`) festgestellt ist und die
    Aufträge zur Mängelbehebung nicht zielführend scheinen oder nicht fristgerecht erfüllt wurden (`auftraegeNichtZielfuehrend`,
    `auftraegeNichtErfuellt`). Kleene-Logik. Die Teiluntersagung („zur Gänze oder teilweise“) ist nicht getrennt modelliert. -/
def untersagungGeboten (gefaehrdung beeintraechtigung auftraegeNichtZielfuehrend auftraegeNichtErfuellt : Wertung) : Wertung :=
  und (oder gefaehrdung beeintraechtigung) (oder auftraegeNichtZielfuehrend auftraegeNichtErfuellt)

/-- **Keine Untersagungspflicht, wenn keine der beiden Alternativen vorliegt:** Sind weder die Gefährdung noch die erhebliche Beeinträchtigung festgestellt, besteht keine Pflicht
    zur Untersagung nach Abs 4, gleich wie die Aufträge ausgehen. -/
theorem untersagung_nie_ohne_grund (z e : Wertung) : untersagungGeboten .nein .nein z e = .nein := by
  cases z <;> cases e <;> rfl

/-- **Offen bleibt offen:** Ist eine Alternative festgestellt, aber offen, ob die Aufträge scheitern, ist die Untersagung offen;
    sind die Aufträge nicht zielführend, genügt die Gefährdung. -/
theorem untersagung_offen : untersagungGeboten .ja .nein .nein .offen = .offen ∧
    untersagungGeboten .ja .nein .ja .offen = .ja ∧ untersagungGeboten .offen .nein .ja .nein = .offen := by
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
    strafbarTrotzUntersagung false .ja = .nein ∧ strafbarTrotzUntersagung true .ja = .ja ∧
      strafbarTrotzUntersagung true .nein = .nein ∧
      strafbarTrotzUntersagung true .offen = .offen := by
  decide

/-- Der Höchstbetrag der Geldstrafe in Euro (nur „bis zu“, keine Mindeststrafe, Annahme 4). -/
def hoechstbetragEuro : Ueberschreitung → Nat
  | .ohneMeldung => 10000
  | .trotzUntersagung => 10000
  | .einstellungNichtAngezeigt => 5000
  | .verschwiegenheit => 2000
  | .geschenkannahme => 2000

/-- **Strafrahmen:** Keine Übertretung des § 49 ist höher bedroht als der Betrieb ohne Meldung (Abs 1). -/
theorem thpg_strafrahmen_hoechstens : ∀ u, hoechstbetragEuro u ≤ hoechstbetragEuro .ohneMeldung := by
  intro u; cases u <;> decide

example : hoechstbetragEuro .ohneMeldung = 10000 ∧ hoechstbetragEuro .einstellungNichtAngezeigt = 5000 ∧
    hoechstbetragEuro .geschenkannahme = 2000 := by decide

/-- § 49 Abs 2: Strafbar ist, wer es unterlässt, die geplante Einstellung oder den geplanten Trägerwechsel rechtzeitig schriftlich
    anzuzeigen. `anzeige`: Tag der schriftlichen Anzeige; `none`: keine schriftliche Anzeige, obwohl ihre Frist abgelaufen ist (eine
    mündliche zählt nicht). -/
def strafbarEinstellung (anzeige : Option Datum) (zeitpunkt : Datum) : Wertung :=
  match anzeige with
  | none => .ja
  | some a => nicht (anzeigeAbs14Abs6Rechtzeitig a zeitpunkt)

example : strafbarEinstellung (some ⟨2026, 4, 1⟩) ⟨2026, 7, 31⟩ = .ja ∧ strafbarEinstellung (some ⟨2026, 4, 1⟩) ⟨2026, 8, 1⟩ = .nein ∧
    strafbarEinstellung none ⟨2026, 8, 1⟩ = .ja := by
  decide +kernel

end AustrianLawLean.TirHPG.Anzeige
