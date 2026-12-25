import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberger Jagdgesetz: Ersatz von Jagd- und Wildschäden (§§ 59, 60)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (CC BY 4.0). Vorarlberger Jagdgesetz (Gesetzesnummer 20000567): § 59
(`LVB40007420`, ab 1. Oktober 2008), § 60 (`LVB40007421`, ab 1. Jänner 2014). Die frühere Fassung von § 60 (`LVB40024793`)
unterscheidet sich für das Modell nicht: Sie bemisst die Gebühren der Schlichter nach dem ‚gerichtlichen Verfahren‘ statt nach
dem vor dem ordentlichen Gericht.

Zitate:
* **§ 59 Abs 1 lit b:** „den durch das Schalenwild am Bewuchs sowie den durch Hasen und Dachse an Feldfrüchten verursachten
  Schaden (Wildschaden) zu ersetzen.“
* **§ 60 Abs 1 Satz 1:** „Schadenersatzansprüche gemäß § 59 sind vom Geschädigten innerhalb von drei Monaten, nachdem er vom
  Eintritt des Schadens Kenntnis erlangt hat, gegenüber dem Jagdnutzungsberechtigten schriftlich geltend zu machen.“
* **§ 60 Abs 5 Satz 3:** „Wenn der Schlichter die Voraussetzungen für eine Schadenersatzpflicht gemäß § 59 nicht als gegeben
  erachtet oder wenn der verglichene Schadensbetrag nicht höher ist als ein vom Jagdnutzungsberechtigten im Verfahren gemäß Abs. 1
  schriftlich angebotener Schadenersatz, sind die Gebühren je zur Hälfte vom Jagdnutzungsberechtigten und vom Geschädigten zu
  tragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 59 gilt in der modellierten Fassung ab 1. Oktober 2008; § 60 ab 2008 mit einer Änderung 2014, die nur den Gebührenmaßstab
betrifft. Von den Übergangsbestimmungen (§§ 69 bis 72) berührt § 69 Abs 7 den Wildschaden: bei Inkrafttreten bestehende Übereinkommen über
eine Pauschalvergütung für Wildschäden bleiben unberührt (siehe ‚Nicht modelliert‘). Die Funktionen mit Datum der
Haftung geben für frühere Schäden `none`.

## Rechtsprechung

Abfrage der Rechtssätze (`ris.py judikatur "JagdG Vlbg §59"` und `§60`, Justiz: je 0 Treffer; Suchworte ‚Wildschaden Vorarlberger
Jagdgesetz Schalenwild‘: 0 Treffer), 25. Dezember 2026. Keine zitiert.

## Befunde

* **Nicht jeder Wildschaden (`nur_schalenwild_hasen_dachse`):** Ersetzt wird nur der Schaden durch Schalenwild am Bewuchs und
  durch Hasen und Dachse an Feldfrüchten.
* **Folge der versäumten drei Monate offen:** § 60 Abs 1 nennt eine Frist, aber keine Rechtsfolge; `meldungRechtzeitig` sagt nur,
  ob sie eingehalten ist.
* **Antrag auf Schlichtung bei der Behörde (`vbg_antrag_weihnachten`):** Ob ein Ende an einem freien Tag nach § 33 Abs 2 AVG
  oder nach Art 5 EuFrÜb rückt, ist offen (**Lesart**); am 24. Dezember gehen die beiden auseinander.
* **Schweigen ist Zustimmung:** Teilt niemand binnen eines Monats nach seinem Erhalt des Gutachtens mit, dass
  er mit der Schadenshöhe nicht einverstanden ist, gilt der Vergleich als geschlossen. Vor Ablauf der Monate ohne Widerspruch
  bleibt es offen.

## Nicht modelliert

* § 69 Abs 7: bestehende Übereinkommen zwischen Jagdberechtigtem und Jagdausschuss über eine Pauschalvergütung für Wildschäden
  bleiben unberührt, mit § 90 Abs 2 des früheren Gesetzes (nicht gelesen). Wie sich das auf den Anspruch auswirkt, ist offen.
* Anrechnung nach § 59 Abs 5, die Streitentscheidung der Behörde nach § 59 Abs 3 Satz 2.
* Bestellung der Schlichter (§ 60 Abs 2), Besichtigungen (Abs 3), Höhe der Gebühren (Abs 5 Satz 1), Zahlungsanspruch nach dem
  Rechtsweg; Verjährung nach dem ABGB.
* `rechtsweg` prüft nicht, ob der Schlichtungsantrag binnen vier Monaten kam (`antragRechtzeitig` steht für sich).
* § 60 Abs 4 Satz 2 (Hinweis des Schlichters auf die Rechtswirkung): Was gilt, wenn er unterbleibt, sagt der Text nicht.
* Abweichende Vereinbarungen (§ 59 Abs 1): `none`.
* Die Fristenunterbrechungen und -hemmungen des Jahres 2020 wegen COVID-19: nicht gelesen und nicht gerechnet.
* Schäden vor dem 1. Oktober 2008: `none`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 59, 60 Vorarlberger Jagdgesetz | `nur_schalenwild_hasen_dachse` (ausgewiesen)

namespace AustrianLawLean.VbgJagdG.Wildschaden

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristfunktion Ende rechtzeitigAvgOderArt5)

/-- Beginn der modellierten Fassung. -/
def geltungsbeginn : Datum := ⟨2008, 10, 1⟩

/-! ## Haftung (§ 59) -/

/-- Wer den Schaden verursacht hat. -/
inductive Verursacher where
  /-- lit a: bei der Ausübung der Jagd der Jagdnutzungsberechtigte, Hilfskräfte, Jagdgäste oder Jagdhunde. -/
  | jagd
  /-- Schalenwild. -/
  | schalenwild
  /-- Hasen oder Dachse. -/
  | haseOderDachs
  /-- Anderes Wild. -/
  | anderesWild
  deriving DecidableEq, Repr

/-- Was beschädigt wurde. -/
inductive Gegenstand where
  /-- Bewuchs, der keine Feldfrucht ist (auch forstlicher). -/
  | sonstigerBewuchs
  /-- Feldfrüchte (auch Bewuchs). -/
  | feldfrucht
  /-- Haustiere. -/
  | haustier
  /-- Grundstück oder noch nicht eingebrachte Früchte ohne Bewuchs. -/
  | grundstueck
  deriving DecidableEq, Repr

/-- § 59 Abs 1: Gehört der Schaden zu den ersatzfähigen? Jagdschäden an Grundstücken, noch nicht eingebrachten Früchten und
    Haustieren; Wildschäden nur durch Schalenwild am Bewuchs (einschließlich Feldfrüchten, **Lesart**: Feldfrüchte sind Bewuchs)
    und durch Hasen und Dachse an Feldfrüchten. -/
def erfasst : Verursacher → Gegenstand → Bool
  | .jagd, _ => true
  | .schalenwild, .sonstigerBewuchs => true
  | .schalenwild, .feldfrucht => true
  | .haseOderDachs, .feldfrucht => true
  | _, _ => false

/-- Der Sachverhalt. -/
structure Schaden where
  /-- Wer ihn verursacht hat. -/
  verursacher : Verursacher
  /-- Beschädigter Gegenstand. -/
  gegenstand : Gegenstand
  /-- Anderes vereinbart (Abs 1). -/
  vereinbarung : Bool
  /-- Gemüse- oder Ziergarten, Baumschule und dergleichen (Abs 2). -/
  gartenOderBaumschule : Bool
  /-- Die üblichen Vorkehrungen waren getroffen (Abs 2). -/
  ueblichGeschuetzt : Wertung := .offen
  /-- Abs 3 (nur besonders gefährdeter forstlicher Bewuchs): Der Jagdnutzungsberechtigte hat auf Verlangen Schutzmittel
      beigestellt, und sie wurden nicht oder nicht fachgerecht angebracht. -/
  schutzmittelNichtAngebracht : Bool
  /-- Abs 4: Der Geschädigte macht rechtmäßige Abwehrmaßnahmen unwirksam. -/
  massnahmeUnwirksam : Bool
  deriving DecidableEq, Repr

/-- § 59: Ist der Schaden zu ersetzen? `none` vor dem 1. Oktober 2008 und bei anderer Vereinbarung. Abs 2 bis 4 betreffen nur
    Wildschäden; die Befreiung nach Abs 3 greift nur bei `sonstigerBewuchs`, nie bei Feldfrüchten. Die Befreiung nach Abs 3 verlangt nach dem Wortlaut besonders gefährdeten forstlichen Bewuchs; das prüft die Funktion nicht, sondern setzt es mit dem Feld `schutzmittelNichtAngebracht` voraus. -/
def ersatz (tag : Datum) (s : Schaden) : Option Wertung :=
  if Datum.lt tag geltungsbeginn || s.vereinbarung then none
  else some <|
    if !erfasst s.verursacher s.gegenstand then .nein
    else if s.verursacher == .jagd then .ja
    else if s.massnahmeUnwirksam || (s.gegenstand == .sonstigerBewuchs && s.schutzmittelNichtAngebracht) then .nein
    else if s.gartenOderBaumschule then s.ueblichGeschuetzt else .ja

/-! ## Verfahren (§ 60) -/

/-- Liegt `tag` noch in der Frist mit dem rechnerischen Ende `ende`? (Art 5 EuFrÜb als Vorgabe des Zivilrechts, **Lesart**.) -/
def bis (ende tag : Datum) : Wertung :=
  if ende.jahr < 2000 || tag.jahr < 2000 then .offen
  else (Fristfunktion.zivilrecht.ende argKalender ende.toTag).rechtzeitig tag.toTag

/-- Höchst- und Verjährungsfrist: Ob ein Ende an einem freien Tag vorrückt, ist offen (**Lesart** mit Gegenlesart). `ja` bis zum
    rechnerischen Ende `ende`, `nein` nach dem verschobenen, dazwischen `offen`. -/
def bisHoechst (ende tag : Datum) : Wertung :=
  if ende.jahr < 2000 || tag.jahr < 2000 then .offen
  else (Ende.aus ende.toTag (Fristfunktion.zivilrecht.ende argKalender ende.toTag).spaet).rechtzeitig tag.toTag

/-- § 60 Abs 1: schriftlich binnen drei Monaten ab Kenntnis. Die Rechtsfolge einer Versäumung nennt der Text nicht. `none`:
    Meldung vor der Kenntnis. -/
def meldungRechtzeitig (kenntnis gemeldet : Datum) (schriftlich : Bool) : Option Wertung :=
  if Datum.lt gemeldet kenntnis then none
  else some (if !schriftlich then .nein else bis (kenntnis.plusMonate 3) gemeldet)

/-- § 60 Abs 3 Satz 1: Antrag auf Schlichtung bei der Behörde binnen vier Monaten ab Kenntnis. Ob das Ende nach § 33 Abs 2 AVG
    oder Art 5 EuFrÜb rückt, ist offen (dazwischen `offen`). `none`: Antrag vor der Kenntnis. -/
def antragRechtzeitig (kenntnis beantragt : Datum) : Option Wertung :=
  if Datum.lt beantragt kenntnis then none
  else some (if kenntnis.jahr < 2000 then .offen else rechtzeitigAvgOderArt5 (kenntnis.plusMonate 4) beantragt)

/-- § 60 Abs 3 vorletzter Satz: den Schlichter spätestens eine Woche vor dem Erntetag verständigen (rückwärts; fällt das Ende auf
    einen freien Tag, offen). -/
def ernteanzeigeRechtzeitig (ernte verstaendigt : Datum) : Wertung :=
  if ernte.jahr < 2000 || verstaendigt.jahr < 2000 then .offen
  else (Fristfunktion.rueckwaerts.ende argKalender (ernte.toTag - 7)).rechtzeitig verstaendigt.toTag

/-- § 60 Abs 4: Gilt eine Seite am Tag `heute` durch Schweigen als zustimmend? `erhalten`: ihr Empfang des Gutachtens;
    `widerspruch`: der Tag, an dem sie dem Schlichter mitgeteilt hat, nicht einverstanden zu sein (`none`: keine Mitteilung). Ein
    Widerspruch im Monat schließt die Zustimmung aus. Vor Ablauf des Monats ohne Widerspruch ist es `offen`: Der Text regelt
    nur das Schweigen, nicht eine ausdrückliche Zustimmung. -/
def zugestimmt (erhalten heute : Datum) (widerspruch : Option Datum) : Wertung :=
  let abgelaufen := (bis (erhalten.plusMonate 1) heute).nicht.oder .offen
  match widerspruch with
  | none => abgelaufen
  | some w => abgelaufen.und (bis (erhalten.plusMonate 1) w).nicht

/-- § 60 Abs 4: Der Vergleich ist geschlossen, wenn Jagdnutzungsberechtigter und Geschädigter zugestimmt haben; jeder Monat läuft
    ab dem eigenen Empfang. -/
def vergleich (erhaltenJaeger erhaltenGeschaedigt heute : Datum) (widerspruchJaeger widerspruchGeschaedigt : Option Datum) :
    Wertung :=
  (zugestimmt erhaltenJaeger heute widerspruchJaeger).und (zugestimmt erhaltenGeschaedigt heute widerspruchGeschaedigt)

/-- § 60 Abs 5: Anteil des Geschädigten an den Gebühren in Hälften (0 oder 1). `verglichen` und `angeboten` in Cent; das Angebot
    ist das schriftliche im Verfahren nach Abs 1. -/
def gebuehrenHaelftenGeschaedigter (pflichtVerneint : Bool) (verglichen angeboten : Option Nat) : Nat :=
  if pflichtVerneint then 1
  else match verglichen, angeboten with
    | some v, some a => if v ≤ a then 1 else 0
    | _, _ => 0

/-- § 60 Abs 6: Stand der Schlichtung für den Rechtsweg. -/
inductive Ausgang where
  /-- lit a: Der Schlichter sieht die Voraussetzungen nicht als gegeben. -/
  | verneint
  /-- lit b: Auf das Gutachten hin kommt kein Vergleich zustande. -/
  | keinVergleich
  /-- Das Gutachten steht noch aus (lit c). -/
  | ausstehend
  /-- Vergleich geschlossen. -/
  | vergleich
  deriving DecidableEq, Repr

/-- § 60 Abs 6: Ordentlicher Rechtsweg, wenn seit dem Eintritt des Schadens weniger als drei Jahre verstrichen sind und lit a, b
    oder c zutrifft (`antrag`: Einbringung des Antrags). Ein Ende an einem freien Tag bleibt offen. Die vier Monate für den
    Antrag sind hier nicht geprüft. -/
def rechtsweg (eintritt antrag heute : Datum) (stand : Ausgang) : Wertung :=
  (bisHoechst (eintritt.plusJahre 3) heute).und <| match stand with
    | .verneint => .ja
    | .keinVergleich => .ja
    | .ausstehend => (bisHoechst (antrag.plusMonate 9) heute).nicht
    | .vergleich => .nein

/-! ## Sätze -/

/-- Wildschaden durch anderes Wild wird nach § 59 nicht ersetzt, und Hasen und Dachse nur an Feldfrüchten. (ausgewiesen: entfaltet die Definition) -/
theorem nur_schalenwild_hasen_dachse (g : Gegenstand) :
    erfasst .anderesWild g = false ∧ (erfasst .haseOderDachs g = true ↔ g = .feldfrucht) := by
  cases g <;> simp [erfasst]

/-- Widerspricht keine Seite, ist nach Ablauf beider Monate der Vergleich geschlossen (ausgewiesen: entfaltet die Definition). -/
theorem schweigen_ist_vergleich (j g heute : Datum) (hj : bis (j.plusMonate 1) heute = .nein)
    (hg : bis (g.plusMonate 1) heute = .nein) : vergleich j g heute none none = .ja := by
  simp only [vergleich, zugestimmt, hj, hg]; rfl

/-- Nach Ablauf der drei Jahre ist der Weg des § 60 Abs 6 in jedem Stand zu (ausgewiesen: entfaltet die Definition). -/
theorem rechtsweg_nie_nach_drei_jahren (eintritt antrag heute : Datum) (stand : Ausgang)
    (h : bisHoechst (eintritt.plusJahre 3) heute = .nein) : rechtsweg eintritt antrag heute stand = .nein := by
  simp only [rechtsweg, h]; cases stand <;> rfl

/-! ## Beispiele -/

/-- Verbiss an einem Acker durch Rehwild (Schalenwild). -/
def musterSchaden : Schaden :=
  { verursacher := .schalenwild, gegenstand := .feldfrucht, vereinbarung := false, gartenOderBaumschule := false,
    schutzmittelNichtAngebracht := false, massnahmeUnwirksam := false }

example :
    ersatz ⟨2026, 6, 1⟩ musterSchaden = some .ja ∧
    ersatz ⟨2008, 10, 1⟩ musterSchaden = some .ja ∧
    ersatz ⟨2008, 9, 30⟩ musterSchaden = none ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with vereinbarung := true } = none ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .anderesWild } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .haseOderDachs, gegenstand := .sonstigerBewuchs } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with gegenstand := .haustier } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .jagd, gegenstand := .haustier } = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with massnahmeUnwirksam := true } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with schutzmittelNichtAngebracht := true } = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with gegenstand := .sonstigerBewuchs, schutzmittelNichtAngebracht := true } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with gartenOderBaumschule := true } = some .offen := by
  decide

/-- Kenntnis am 24. August 2026: vier Monate enden am Donnerstag, 24. Dezember. Nach Art 5 EuFrÜb ist der 28. zu spät, nach
    § 33 Abs 2 AVG noch rechtzeitig: offen; am 29. Dezember verspätet. -/
theorem vbg_antrag_weihnachten :
    antragRechtzeitig ⟨2026, 8, 24⟩ ⟨2026, 12, 24⟩ = some .ja ∧ antragRechtzeitig ⟨2026, 8, 24⟩ ⟨2026, 12, 28⟩ = some .offen ∧
    antragRechtzeitig ⟨2026, 8, 24⟩ ⟨2026, 12, 29⟩ = some .nein := by
  decide +kernel

/-- Kenntnis am Montag, 1. Juni 2026: drei Monate bis Dienstag, 1. September, vier Monate bis Donnerstag, 1. Oktober. -/
example :
    meldungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ true = some .ja ∧ meldungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 9, 2⟩ true = some .nein ∧
    meldungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ false = some .nein ∧
    meldungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ true = some .ja ∧ meldungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ true = none ∧
    antragRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 10, 1⟩ = some .ja ∧ antragRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 10, 2⟩ = some .nein ∧
    antragRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ = some .ja ∧ antragRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ = none ∧
    ernteanzeigeRechtzeitig ⟨2026, 9, 20⟩ ⟨2026, 9, 12⟩ = .ja ∧
    ernteanzeigeRechtzeitig ⟨2026, 9, 20⟩ ⟨2026, 9, 13⟩ = .offen := by
  decide +kernel

/-- Beide erhalten das Gutachten am 1. Juni 2026: Der Monat endet am Mittwoch, 1. Juli. Erhält die Jagdseite es erst am
    10. Juni, läuft ihr Monat bis Freitag, 10. Juli. -/
example :
    vergleich ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ none none = .offen ∧
    vergleich ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ (some ⟨2026, 6, 10⟩) none = .nein ∧
    vergleich ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 2⟩ none none = .ja ∧
    vergleich ⟨2026, 6, 10⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 2⟩ none none = .offen ∧
    vergleich ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 2⟩ (some ⟨2026, 7, 1⟩) none = .nein ∧
    vergleich ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 2⟩ none (some ⟨2026, 7, 1⟩) = .nein ∧
    vergleich ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 2⟩ none (some ⟨2026, 7, 2⟩) = .ja := by
  decide +kernel

example : vergleich ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 2⟩ none none = .ja :=
  schweigen_ist_vergleich _ _ _ (by decide +kernel) (by decide +kernel)

example :
    gebuehrenHaelftenGeschaedigter true none none = 1 ∧
    gebuehrenHaelftenGeschaedigter false (some 50000) (some 50000) = 1 ∧
    gebuehrenHaelftenGeschaedigter false (some 50001) (some 50000) = 0 ∧
    gebuehrenHaelftenGeschaedigter false (some 50000) none = 0 ∧
    gebuehrenHaelftenGeschaedigter false none (some 50000) = 0 := by
  decide

/-- Schaden am 1. Juni 2026, Antrag am 1. August: Neun Monate enden rechnerisch am Samstag (Feiertag), 1. Mai 2027, drei Jahre
    am Freitag, 1. Juni 2029. Schaden am 2. Juni 2026: drei Jahre enden am Samstag, 2. Juni 2029. -/
example :
    rechtsweg ⟨2026, 6, 1⟩ ⟨2026, 8, 1⟩ ⟨2026, 9, 1⟩ .verneint = .ja ∧
    rechtsweg ⟨2026, 6, 1⟩ ⟨2026, 8, 1⟩ ⟨2027, 5, 1⟩ .ausstehend = .nein ∧
    rechtsweg ⟨2026, 6, 1⟩ ⟨2026, 8, 1⟩ ⟨2027, 5, 2⟩ .ausstehend = .offen ∧
    rechtsweg ⟨2026, 6, 1⟩ ⟨2026, 8, 1⟩ ⟨2027, 5, 4⟩ .ausstehend = .ja ∧
    rechtsweg ⟨2026, 6, 1⟩ ⟨2026, 8, 1⟩ ⟨2029, 6, 1⟩ .keinVergleich = .ja ∧
    rechtsweg ⟨2026, 6, 1⟩ ⟨2026, 8, 1⟩ ⟨2029, 6, 2⟩ .keinVergleich = .nein ∧
    rechtsweg ⟨2026, 6, 2⟩ ⟨2026, 8, 1⟩ ⟨2029, 6, 4⟩ .keinVergleich = .offen ∧
    rechtsweg ⟨2026, 6, 1⟩ ⟨2026, 8, 1⟩ ⟨2026, 9, 1⟩ .vergleich = .nein := by
  decide +kernel

example : rechtsweg ⟨2026, 6, 1⟩ ⟨2026, 8, 1⟩ ⟨2029, 6, 2⟩ .verneint = .nein :=
  rechtsweg_nie_nach_drei_jahren _ _ _ _ (by decide +kernel)

/-! Grenztage und Zweige. -/

example : antragRechtzeitig ⟨1999, 12, 31⟩ ⟨2000, 1, 3⟩ = some .offen ∧ antragRechtzeitig ⟨2000, 1, 3⟩ ⟨2000, 1, 3⟩ = some .ja := by
  decide +kernel

/-! Ende an einem Samstag: Meldung und Widerspruch am folgenden Montag sind noch in der Frist. -/

example : meldungRechtzeitig ⟨2026, 5, 1⟩ ⟨2026, 8, 3⟩ true = some .ja ∧
    zugestimmt ⟨2026, 7, 1⟩ ⟨2026, 9, 1⟩ (some ⟨2026, 8, 3⟩) = .nein := by decide +kernel

end AustrianLawLean.VbgJagdG.Wildschaden
