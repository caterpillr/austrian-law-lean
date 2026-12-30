import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# KWK-Gesetz: Investitionszuschuss, erneuerte Anlagen und Fristen (§§ 2, 5, 11, 13 KWK-Gesetz)

Fassung: RIS, Gesetzesnummer 20005916, geltende Fassung am 30. Dezember 2026. § 2 `NOR40164186` (seit 1. 2. 2015),
§ 5 `NOR40164189` (seit 1. 2. 2015), § 11 `NOR40164197` (seit 1. 2. 2015), § 13 `NOR40230506` (seit 8. 1. 2021).

Zitate:
* **§ 2 KWK-Gesetz:** „Gegenstand dieses Gesetzes ist die Förderung neuer hocheffizienter KWK-Anlagen durch
  Investitionszuschüsse, soweit diese Anlagen nicht bereits durch andere staatliche Mittel gefördert werden.“
* **§ 5 Abs 1 Z 8 KWK-Gesetz:** „erneuerte KWK-Anlagen“ sind jene, „deren Kosten der Erneuerung mindestens 50% der Kosten
  einer Neuinvestition der Gesamtanlage (inklusive Baukörper, exklusive Grundstückskosten) betragen“.
* **§ 11 Abs 4 KWK-Gesetz:** „Bei Anlagen, die gemäß § 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 13/2009 eine
  Zusicherung des Investitionszuschusses erhalten haben, gilt der Antrag auf Investitionszuschuss als zurückgezogen und
  die Zusicherung des Investitionszuschusses als verfallen, wenn die Anlage nicht innerhalb von vier Jahren nach
  Zusicherung des Investitionszuschusses durch den Bundesminister für Wissenschaft, Forschung und Wirtschaft in Betrieb
  genommen wird.“ „Diese Frist kann von der Abwicklungsstelle für die Gewährung von Investitionszuschüssen einmal um
  weitere zwei Jahre verlängert werden, wenn besonders berücksichtigungswürdige Gründe vorliegen.“
* **§ 13 Abs 4 KWK-Gesetz:** „§ 7 ist auf Förderungen, die bis zum 31. Dezember 2020 gewährt werden, weiterhin
  anwendbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fassungen von §§ 2, 5 und 11 gelten seit 1. 2. 2015, § 13 Abs 4 seit 8. 1. 2021. `verfallenAm` gilt für den
Beurteilungstag: vor dem 1. 2. 2015 antwortet die Funktion `none`; die Fassung davor ist nicht gelesen. `paragraph7Am`
antwortet vor dem 8. 1. 2021 mit `none`. Die COVID-19-Gesetze 2020 zur Hemmung von Fristen: § 11 Abs 4 verlangt die
Inbetriebnahme einer Anlage, keine Verfahrenshandlung vor Behörde oder Gericht. Eine Hemmung dafür ist nicht geprüft und
nicht modelliert; `verfallen` rechnet ohne sie.

## Rechtsprechung

Keine. Suche im RIS nach dem Gesetzestitel (Vwgh, Lvwg, Vfgh, Rechtssätze aller Gerichte) sowie nach § 5, § 8 und § 11
ohne Treffer; Entscheidungstexte für Vwgh ohne Treffer (Stand 30. 12. 2026).

## Befunde

* **Nach 2020 gibt es keinen Zuschuss nach diesem Gesetz mehr (`rahmenFuerGewaehrung`):** § 7 ist mit 31. 12. 2020 außer
  Kraft (§ 13 Abs 4). `rahmen` allein prüft nur Anlage, Effizienz und Nichtförderung und sagt nie `ja`; ob § 7 für die
  Bewilligung noch greift, entscheidet das Datum der Gewährung.
* **Zusicherungen anderer Fassungen fallen nicht unter § 11 Abs 4 (`verfallen`):** Die Regel gilt nur für Zusicherungen
  nach § 7 in der Fassung von 2009. Für alle anderen sagt § 11 Abs 4 nichts: `none` (nicht geregelt), nicht `nein`.
* **Vier Jahre eingehalten ist sicher nicht verfallen (`verfallen_nicht_bis_vier_jahre`):** Bis zum Jahrestag `nein`.
  Danach hängt es an Verlängerung und Verschiebung: Der Jahrestag kann auf einen Samstag, Sonntag oder Feiertag fallen,
  und § 903 ABGB könnte das Ende verschieben. Bis zum nächsten Werktag (`Grundlagen.Fristende`, Kalender der Feiertage)
  bleibt es `offen`, danach `ja` (`kwk_beispiel_verschiebung`). Eine verspätete Inbetriebnahme vor dem 1. 2. 2015 bleibt
  `offen`, weil die gelesene Fassung erst seither gilt (`kwk_beispiel_vor_fassung`).
* **Die Verlängerung ist eine Eingabe:** Die Frist „kann“ verlängert werden. `verl = ja` heißt, dass die
  Abwicklungsstelle tatsächlich verlängert hat; das Vorliegen ‚besonders berücksichtigungswürdiger Gründe‘ allein genügt nicht.
* **Erneuert nur bei mindestens halber Neuinvestition (`erneuert50_grenze`):** Genau 50 % genügen; ganzzahlig:
  Neuinvestition ≤ 2 · Erneuerung. Mehr Erneuerungskosten machen die Anlage nie weniger erneuert (`erneuert50_monoton`).

**Annahmen:** (1) Die Zusicherung ist das Datum, mit dem der Bundesminister sie erteilt hat (Eingabe). (2) Der Jahrestag
ist das Fristende (`Datum.plusJahre`). (3) Ob sich ein Ende am freien Tag verschiebt, ist als Lesart offen: Zwischen Jahrestag
und nächstem Werktag antwortet das Modell `offen`. (4) Kosten in Cent; Erneuerung und Neuinvestition ohne Grundstückskosten.
(5) Lesart zu § 2: Die Eingabe `neu` gilt für neue und erneuerte Anlagen (§ 5 Abs 1 Z 6 und Z 8); bestehende Anlagen
ohne Erneuerung sind nicht gefördert (`neu = nein`). Das folgt nicht aus dem Wortlaut von § 2 allein, sondern aus § 4
(Erneuerung) und § 8 Abs 1 (`NOR40164192`: „bestehender, neuer oder erneuerter“); deshalb ist es eine Lesart.

## Nicht modelliert

* § 5 Abs 1 Z 6 und Z 8 mit dem Stichtag des Inkrafttretens der KWK-Novelle 2014 (BGBl. I Nr. 72/2014) und dem
  Baubeginn: Der Text nennt kein Datum, § 13 Abs 2 lässt es von der Genehmigung durch die Kommission abhängen. Der
  Baubeginn und die Einstufung neu oder erneuert stehen in der Eingabe `neu`; `erneuert50` prüft nur die Kosten.
* § 5 Abs 1 Z 8 Halbsatz 2 (thermische Kraftwerksanlagen, denen Anlagenteile zur Auskopplung von Wärme neu hinzugefügt
  werden): Die Einstufung als Erneuerung bleibt Eingabe.
* § 7 und § 10 (am 31. 12. 2020 außer Kraft): Wortlaut nicht in der Fassung; nur die Weitergeltung nach § 13 Abs 4.
* § 9 (Abwicklung durch die Abwicklungsstelle, Energiebeirat), § 11 Abs 1 bis 3 (anhängige Verfahren, Verträge,
  Kontingente), § 12 (EU-Herkunftszertifikate), § 12a (COVID-19: Verlängerung von Fristen nach § 7 Abs 6; die Fristen
  stehen in dem nicht mehr geltenden § 7 und sind nicht modelliert).
* § 12 Abs 2: Zertifikate, keine Rechtsfolge für einen Förderwerber.
* § 3, § 4, § 6, § 14: Umsetzungsakte, Ziele, Verweisungen, Vollziehung.

@nicht-modelliert 20005916/p5/abs1/z1: Begriffsbestimmung.
@nicht-modelliert 20005916/p5/abs1/z2: Begriffsbestimmung.
@nicht-modelliert 20005916/p5/abs1/z3: Begriffsbestimmung.
@nicht-modelliert 20005916/p5/abs1/z4: Begriffsbestimmung.
@nicht-modelliert 20005916/p5/abs1/z5: Begriffsbestimmung.
@nicht-modelliert 20005916/p5/abs1/z6: Neue Anlage (Baubeginn) ist Eingabe `neu`.
@nicht-modelliert 20005916/p5/abs1/z7: Begriffsbestimmung.
@nicht-modelliert 20005916/p5/abs1/satz1: Einleitung der Begriffe.
@nicht-modelliert 20005916/p5/abs2: Verweis auf ÖSG 2012 und ElWOG.
@nicht-modelliert 20005916/p5/abs3: Sprachliche Gleichbehandlung.
@nicht-modelliert 20005916/p11/abs1: Übergang anhängiger Verfahren.
@nicht-modelliert 20005916/p11/abs2: Vertrag mit der Abwicklungsstelle.
@nicht-modelliert 20005916/p11/abs3: Nicht ausgeschöpfte Kontingente.
@nicht-modelliert 20005916/p11/abs4/satz3: Nachweis der Inbetriebnahme.
@nicht-modelliert 20005916/p13/t1: Inkrafttreten der Stammfassung.
@nicht-modelliert 20005916/p13/abs2: Inkrafttreten der Novelle 2014 mit beihilfenrechtlicher Genehmigung.
@nicht-modelliert 20005916/p13/abs3: Inkrafttreten.
@nicht-modelliert 20005916/p13/abs4/satz1: Außerkrafttreten von §§ 7 und 10; berücksichtigt in `rahmenFuerGewaehrung`.
@nicht-modelliert 20005916/p13/abs5: Inkrafttreten der Novelle 2021.
@nicht-modelliert 20005916/p13/abs6: Inkrafttreten der Novelle 2021.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 5 Abs 1 Z 8, 11 Abs 4, 13 Abs 4 KWK-Gesetz | `rahmen_nie_ja`, `verfallen_nicht_bis_vier_jahre`, `erneuert50_grenze`

namespace AustrianLawLean.KWKG.Foerderung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Kostenschwelle des § 5 Abs 1 Z 8: Die Kosten der Erneuerung betragen mindestens die Hälfte der Neuinvestition
    (ganzzahlig: Neuinvestition ≤ 2 · Erneuerung; Beträge in Cent; ohne Neuinvestition `false`). Notwendig, nicht
    hinreichend: Der Baubeginn nach der KWK-Novelle 2014 gehört nicht zu dieser Funktion.
    @key 20005916/p5/abs1/z8 -/
def erneuert50 (erneuerungCent neuinvestCent : Nat) : Bool :=
  decide (0 < neuinvestCent) && decide (neuinvestCent ≤ 2 * erneuerungCent)

/-- Das späteste mögliche Ende, wenn sich ein Jahrestag am freien Tag verschiebt (Wochenende, Feiertag, Karfreitag). -/
def spaetestesEnde (jahrestag : Datum) : AustrianLawLean.AVG.Fristen.Tag :=
  if jahrestag.jahr < 2000 then jahrestag.toTag
  else (Fristende.Regel.zivilrecht.ende Fristende.argKalender jahrestag.toTag).spaet

/-- § 11 Abs 4 für eine Zusicherung. `unter2009`: Eingabe, ob die Zusicherung nach § 7 Fassung BGBl. I Nr. 13/2009
    erteilt wurde. `nein`: die Regel gilt nicht, `none` (nicht geregelt). Sonst `nein` (nicht verfallen), `ja`
    (verfallen) oder `offen`. Ein Ende am Jahrestag selbst oder davor ist `nein`. Mit Verlängerung (`verl = ja`) gilt
    das Ende nach sechs Jahren, ohne Verlängerung nach vier. Vom Jahrestag bis zum nächsten Werktag `offen`.
    Eine Zusicherung vor 2009 kann nicht nach der Fassung von 2009 erteilt sein: `offen`. Ging die Anlage verspätet, aber schon
    vor dem 1. 2. 2015 in Betrieb, ist es `offen`: Ob die gelesene Fassung so weit zurückwirkt, ist nicht geprüft.
    @key 20005916/p11/abs4/satz1
    @key 20005916/p11/abs4/satz2 -/
def verfallen (zusicherung inbetrieb : Datum) (verl unter2009 : Wertung) : Option Wertung :=
  let e4 := zusicherung.plusJahre 4
  let e6 := zusicherung.plusJahre 6
  let r : Wertung :=
    if Datum.le inbetrieb e4 then .nein
    else match verl with
      | .ja =>
        if Datum.le inbetrieb e6 then .nein
        else if inbetrieb.toTag ≤ spaetestesEnde e6 then .offen
        else .ja
      | .nein =>
        if inbetrieb.toTag ≤ spaetestesEnde e4 then .offen
        else .ja
      | .offen =>
        if inbetrieb.toTag ≤ spaetestesEnde e6 then .offen
        else .ja
  match unter2009 with
  | .nein => none
  | .ja => some (if zusicherung.jahr < 2009 then .offen else if r = .ja ∧ inbetrieb.lt ⟨2015, 2, 1⟩ = true then .offen else r)
  | .offen => some (if zusicherung.jahr < 2009 then .offen else if r = .nein then .nein else .offen)

/-- Geltungsbeginn der Fassung von § 11 Abs 4 (§§ 2, 5, 11: seit 1. 2. 2015). -/
def geltungsbeginn : Datum := ⟨2015, 2, 1⟩

/-- Die Fassung von § 11 Abs 4 gilt für den Beurteilungstag `beurteilung` ab 1. 2. 2015; davor `none`. -/
def verfallenAm (beurteilung zusicherung inbetrieb : Datum) (verl unter2009 : Wertung) :
    Option (Option Wertung) :=
  if beurteilung.lt geltungsbeginn then none
  else some (verfallen zusicherung inbetrieb verl unter2009)

/-- § 13 Abs 4: auf Förderungen, die bis zum 31. 12. 2020 gewährt wurden, bleibt § 7 (alte Fassung) anwendbar.
    @key 20005916/p13/abs4/satz2 -/
def paragraph7 (gewaehrt : Datum) : Wertung :=
  if Datum.le gewaehrt ⟨2020, 12, 31⟩ then .ja else .nein

/-- Die Fassung von § 13 Abs 4 gilt ab 8. 1. 2021; davor `none`. -/
def paragraph7Am (s : Datum) (gewaehrt : Datum) : Option Wertung :=
  if s.lt ⟨2021, 1, 8⟩ then none else some (paragraph7 gewaehrt)

/-- § 2 mit § 5 Abs 1 Z 8 (`neu`: neue oder erneuerte Anlage), § 8 (`effizienz`) und der Nichtförderung
    (`anderweitig` ja: ganz anderweitig gefördert). Alle drei müssen gelten. Sagt nichts zu § 7 (siehe
    `rahmenFuerGewaehrung`). Die Antwort ist nie `ja`: Die drei sind nur notwendige Voraussetzungen (§ 8 Abs 1: „nur zulässig,
    wenn“), die weiteren Voraussetzungen des außer Kraft getretenen § 7 sind nicht modelliert. `nein` schließt den Zuschuss aus,
    `offen` heißt: aus diesen drei Gründen nicht ausgeschlossen.
    @key 20005916/p2 -/
def rahmen (neu effizienz anderweitig : Wertung) : Wertung :=
  Wertung.und (Wertung.und (Wertung.und neu effizienz) (Wertung.nicht anderweitig)) .offen

/-- Der Rahmen für eine am Tag `gewaehrt` bewilligte Förderung: nach dem 31. 12. 2020 `nein` (§ 7 außer Kraft),
    sonst `rahmen` (nie `ja`). Vor dem 1. 2. 2015 ist die Fassung nicht gelesen: `offen`. -/
def rahmenFuerGewaehrung (gewaehrt : Datum) (neu effizienz anderweitig : Wertung) : Wertung :=
  if gewaehrt.lt geltungsbeginn then .offen
  else Wertung.und (paragraph7 gewaehrt) (rahmen neu effizienz anderweitig)

theorem erneuert50_grenze :
    erneuert50 50 100 = true ∧ erneuert50 4999 10000 = false ∧ erneuert50 5000 10000 = true ∧
    erneuert50 0 0 = false := by
  decide

theorem erneuert50_monoton (e e' n : Nat) (h : e ≤ e') (hn : erneuert50 e n = true) :
    erneuert50 e' n = true := by
  simp only [erneuert50, Bool.and_eq_true, decide_eq_true_eq] at hn ⊢
  omega

/-- Geht die Anlage bis zum Jahrestag in Betrieb, ist die Zusicherung nicht verfallen; die Verlängerung und die
    Verschiebung spielen dann keine Rolle. -/
theorem verfallen_nicht_bis_vier_jahre (z inb : Datum) (verl unter2009 : Wertung)
    (h : Datum.le inb (z.plusJahre 4) = true) (hz : ¬ z.jahr < 2009) :
    verfallen z inb verl unter2009 = if unter2009 = .nein then none else some .nein := by
  cases unter2009 <;> simp [verfallen, h, hz]

/-- Verspätete Inbetriebnahme vor der gelesenen Fassung (Jahrestag 1. 3. 2014, Betrieb am 31. 1. 2015): `offen`; am 1. 2. 2015 `ja`. -/
theorem kwk_beispiel_vor_fassung :
    verfallen ⟨2010, 3, 1⟩ ⟨2015, 1, 31⟩ .nein .ja = some .offen ∧
    verfallen ⟨2010, 3, 1⟩ ⟨2015, 2, 1⟩ .nein .ja = some .ja := by
  decide +kernel

/-- Beispiel Verschiebung: Zusicherung am 1. 3. 2011, Jahrestag 1. 3. 2015 (ein Sonntag).
    Am Jahrestag `nein`; am Montag (nächster Werktag) `offen`; ab 3. 3. 2015 `ja`
    (Zusicherung nach der Fassung 2009, keine Verlängerung). -/
theorem kwk_beispiel_verschiebung :
    verfallen ⟨2011, 3, 1⟩ ⟨2015, 3, 1⟩ .nein .ja = some .nein ∧
    verfallen ⟨2011, 3, 1⟩ ⟨2015, 3, 2⟩ .nein .ja = some .offen ∧
    verfallen ⟨2011, 3, 1⟩ ⟨2015, 3, 3⟩ .nein .ja = some .ja := by
  decide

/-- Verlängerung um zwei Jahre (Eingabe `ja`): bis zum Jahrestag nach sechs Jahren (1. 3. 2016 nach 2010) `nein`. -/
theorem kwk_beispiel_verlaengerung :
    verfallen ⟨2010, 3, 1⟩ ⟨2015, 1, 1⟩ .ja .ja = some .nein ∧
    verfallen ⟨2010, 3, 1⟩ ⟨2016, 3, 1⟩ .ja .ja = some .nein ∧
    verfallen ⟨2010, 3, 1⟩ ⟨2016, 3, 2⟩ .ja .ja = some .ja := by
  decide

/-- Zusicherung nicht nach der Fassung 2009: keine Regel, `none` (nicht geregelt), auch bei spätem Betrieb. -/
theorem kwk_beispiel_nicht_geregelt :
    verfallen ⟨2016, 3, 1⟩ ⟨2030, 1, 1⟩ .nein .nein = none := by
  decide

theorem kwk_beispiel_paragraph7 :
    paragraph7 ⟨2020, 12, 31⟩ = .ja ∧ paragraph7 ⟨2021, 1, 1⟩ = .nein := by
  decide

/-- Ein feststehendes `nein` schlägt ein offenes: Effizienz nein, neu offen, nicht anderweitig gefördert: `nein`.
    Eine ganz anderweitig geförderte Anlage (anderweitig `ja`) bekommt keinen Zuschuss nach § 2: `nein`. Sind alle drei
    Voraussetzungen erfüllt, bleibt es `offen`. -/
theorem rahmen_nein_schlaegt_offen :
    rahmen .offen .nein .nein = .nein ∧ rahmen .ja .ja .ja = .nein ∧ rahmen .ja .ja .nein = .offen := by
  decide

/-- Aus den drei notwendigen Voraussetzungen folgt nie eine Zusage. -/
theorem rahmen_nie_ja (n e a : Wertung) : rahmen n e a ≠ .ja := by
  cases n <;> cases e <;> cases a <;> decide

/-- Nach dem 31. 12. 2020 gibt es keinen Zuschuss mehr, auch bei sonst erfüllten Voraussetzungen; davor bleibt es offen. -/
theorem kwk_beispiel_nach_2020 :
    rahmenFuerGewaehrung ⟨2000, 1, 1⟩ .ja .ja .nein = .offen ∧
    rahmenFuerGewaehrung ⟨2026, 12, 30⟩ .ja .ja .nein = .nein ∧
    rahmenFuerGewaehrung ⟨2020, 6, 1⟩ .ja .ja .nein = .offen ∧
    rahmenFuerGewaehrung ⟨2020, 6, 1⟩ .ja .nein .nein = .nein := by
  decide

end AustrianLawLean.KWKG.Foerderung
