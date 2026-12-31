import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.GSVG.Beitrag

/-!
# GSVG: Beiträge der Pensionisten und freiwillig Versicherten, Erstattung, Bundesbeitrag (§§ 28 bis 34b)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 28 (`NOR40125186`), § 29
(`NOR40269476`), § 29a (`NOR40178452`), § 30 (`NOR40174392`), § 31 (`NOR40190635`), § 32 (`NOR40174393`), § 32a
(`NOR40125174`), § 33 (`NOR40248159`), § 33a (`NOR40049997`), § 34 (`NOR40060140`), § 34b (`NOR12098508`). BGBl. I Nr. 147/2026
ändert diese Paragraphen nicht. § 35 Abs 7 (Beiträge aus ausländischen Renten) ist hier
gerechnet.

Zitate:
* **§ 29 Abs 1 Satz 1 GSVG** (`NOR40269476`): „ist ein Betrag von 6% einzubehalten, wenn und solange sich der in Betracht
  kommende Pensionist (Übergangsgeldbezieher) ständig im Inland aufhält und nicht gemäß § 4 Abs. 1 oder 2 von der
  Pflichtversicherung ausgenommen ist.“
* **§ 30 Abs 1 GSVG** (`NOR40174392`): „Beitragsgrundlage für Weiterversicherte in der Krankenversicherung ist die
  Höchstbeitragsgrundlage (§ 25 Abs. 5).“ Abs 3 lit b: „daß die Höhe der monatlichen Unterhaltsverpflichtung 25 vH der
  monatlichen Höchstbeitragsgrundlage gemäß § 25 Abs. 5 beträgt.“
* **§ 32 Abs 2 Satz 1 GSVG** (`NOR40174393`): „vor Vollendung des 18. Lebensjahres 25 vH, nach Vollendung des 18. Lebensjahres
  100 vH, des jeweiligen Beitrages des Pflichtversicherten.“
* **§ 33 Abs 1 Satz 1 GSVG** (`NOR40248159`): „ist ein Zwölftel der Summe der Beitragsgrundlagen des letzten Kalenderjahres vor
  dem Ausscheiden aus der Pflichtversicherung.“ Abs 6: „22,8% der Beitragsgrundlage“. Abs 7: „sechs Siebentel der doppelten
  Höchstbeitragsgrundlage gemäß § 48 nicht übersteigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (VwGH): `GSVG § 29` null Treffer, `§ 33` ein Treffer (nicht ausgewertet). §§ 28, 29a, 30 bis 32a,
33a bis 34b nicht abgefragt.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt. **Wortlautfragen:** § 30 Abs 4 spricht für Weiterversicherte von „dem für die
Pflichtversicherten geltenden Beitragssatz“ (7,65 Prozent nach § 27 Abs 1 oder die 6,8 Prozent, die Pflichtversicherte nach
Abs 1a selbst tragen), beides wird ausgegeben. § 28 Abs 2 nennt den Pauschalbetrag nach § 56a Abs 2 ASVG mit dem Klammerwort
Zusatzbeitrag; welcher der beiden dort verlautbarten Beträge gemeint ist, ist offen, der Betrag ist Eingabe.

## Befunde

* **Pensionisten: 6 Prozent (`pensionisten_beispiele`):** vom Versicherer einbehalten, bei Aufenthalt im Inland; 2025 bei
  Ausgleichszulage ohne Bonus 5,1 Prozent. Keine Waisenpension.
* **Familienversicherung unter 18 ein Viertel (`familie_beispiele`):** Für Angehörige vor dem 18. Geburtstag 25, danach 100
  Prozent des Beitrags der Pflichtversicherten.
* **Höherversicherung höchstens sechs Siebentel der doppelten Höchstbeitragsgrundlage (`hoeherversicherung_deckel_2026`).**
* **Pflege naher Angehöriger:** Wer für die Pflege ab Stufe 3 aus der Pflichtversicherung ausscheidet, ist als Weiterversicherte
  Person nach § 33 Abs 9 beitragsfrei; der Bund trägt die Beiträge, je Pflegefall nur für eine Person
  (`weiter_pv_beispiele`).

**Annahmen:** (1) Beträge in Cent; wo kein Rundungssatz besteht, wird in Zehntel- oder Zehntausendstel Cent ausgegeben, außer in
§ 33 Abs 5, der auf Cent zu runden verlangt (kaufmännisch, Annahme). (2) Ein gerechtfertigtes Absenken nach § 30 Abs 2 und § 33
Abs 3 ist eine Wertung. (3) Alle Aufwertungsfaktoren sind Eingabe.

## Nicht modelliert

* Die Verfahren der Überweisung zwischen den Versicherungen und das Vorliegen des Anspruchs auf Sachleistungen aus einem
  Abkommen.

@nicht-modelliert p29/abs1/satz4: RIS-Anmerkung, Abs 1a aufgehoben
@nicht-modelliert p29a/abs2/satz1: Ermittlungspflicht des Trägers, keine Rechtsfolge für die Versicherte
@nicht-modelliert p29a/abs2/satz2: Feststellungen des Trägers zu Höhe und auszahlender Stelle, keine Rechtsfolge
@nicht-modelliert p29a/abs2/satz3: Anspruch auf Bescheid auf Antrag (§ 194 mit §§ 409 ff ASVG), Verfahrensrecht
@nicht-modelliert p29a/abs5/satz3: Verweis auf die Vorschriften für Krankenversicherungsbeiträge, hier nicht einzeln
@nicht-modelliert p30/abs3/satz2: Einleitung der lit a und b, gerechnet in `unterhaltAnzunehmen`
@nicht-modelliert p31/abs2/satz1: Die Satzung setzt den Beitrag fest; deren Wert liegt nicht vor
@nicht-modelliert p31/abs2/satz4: Zielvorgabe für die Satzung (Kostendeckung und Barreserve), ohne Betrag je Person
@nicht-modelliert p31/abs2/satz5: RIS-Anmerkung, Beträge mit 28. Jänner 2021 entfallen (BGBl. II Nr. 36/2021)
@nicht-modelliert p33/abs1/satz3: Die Deckelung und der Faktor stehen in `weiterPvBgl`
@nicht-modelliert p33/abs8/satz1: Schuldner ist die versicherte Person, in `weiterPvSchuldner` gerechnet
@nicht-modelliert p33/abs9/satz3: RIS-Anmerkung, Abs 10 aufgehoben
@nicht-modelliert p34/abs2: Bevorschussung des Bundesbeitrags nach Kassenlage, keine Rechtsfolge für Versicherte
@nicht-modelliert p34b/t1/satz1: Bundesbeitrag für die Geschäftsjahre 1996 und 1997, abgelaufen
@nicht-modelliert p34b/t1/satz2: Obergrenze desselben Beitrags für die Jahre 1996 und 1997, abgelaufen

Keine Rechtsauskunft. Siehe README.

## Mutationstest

`tools/mutiere.py` (31. 12. 2026), nach zwei ergänzten Randfällen keine Überlebenden. `auslandsBeitragFaellig` und
`schuldetSelbst` haben keinen gültigen Mutanten; `vereinbarung_unerheblich` belegt, dass die Vereinbarung nichts ändert.

-/

-- Modultabelle: §§ 28 bis 34b GSVG, § 35 Abs 7 | `pensionisten_beispiele`, `familie_beispiele`, `hoeherversicherung_deckel_2026`, `weiter_pv_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.BeitraegeWeitere

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 28: Präsenz- und Ausbildungsdienst -/

/-- § 28 Abs 1 und 3: Während des Präsenz- oder Ausbildungsdienstes ruht die Beitragspflicht des Versicherten und für
    familienversicherte Angehörige (§ 10), außer für nach § 8 Abs 1 Z 1 lit e ASVG Teilversicherte.
    @key p28/abs1/satz1
    @key p28/abs1/satz2
    @key p28/abs3 -/
def beitragspflichtRuht (imDienst teilversichertLitE : Bool) : Bool := imDienst && !teilversichertLitE

/-- § 28 Abs 2: Pauschale des Bundes je Monat in Cent: je Angehörigem (§ 83) `satz`, je familienversichertem Angehörigen (§ 10)
    der bisherige Familienbeitrag.
    @key p28/abs2 -/
def bundPauschale (angehoerige satz familienversicherte familienbeitrag : Nat) : Nat :=
  angehoerige * satz + familienversicherte * familienbeitrag

/-! ## §§ 29, 29a: Pensionisten und ausländische Renten -/

/-- Lage einer Pension für den Einbehalt. -/
structure PensionLage where
  /-- Waisenpension. -/
  waisenpension : Bool
  /-- Person nach § 3 Abs 1 Z 1. -/
  p3abs1z1 : Bool
  inland : Bool
  /-- Ständiger Aufenthalt in einem Abkommensstaat mit Sachleistungsanspruch, ohne gegenteilige Bestimmung im Abkommen. -/
  abkommensstaat : Bool
  /-- Ausgenommen nach § 4 Abs 1 oder 2. -/
  ausgenommen : Bool
  /-- Ausgleichszulage, ohne Ausgleichszulagen- oder Pensionsbonus (nur 2025 von Bedeutung). -/
  nurAusgleichszulage : Bool
  deriving DecidableEq, Repr

/-- § 29 Abs 1 Satz 1 und 3 (mit § 418 Abs 5 für 2025): Einbehalt in Basispunkten; 0, wenn nichts einzubehalten ist.
    @key p29/abs1/satz1
    @key p29/abs1/satz3 -/
def einbehaltBp (jahr : Nat) (l : PensionLage) : Nat :=
  if l.waisenpension || !l.p3abs1z1 || l.ausgenommen || !(l.inland || l.abkommensstaat) then 0
  else if decide (jahr = 2025) && l.nurAusgleichszulage then 510 else 600

/-- § 29 Abs 1 Satz 2: Zur Pension zählen auch Kinderzuschüsse, Ausgleichszulagenboni, Pensionsboni und Ausgleichszulagen.
    @key p29/abs1/satz2 -/
def pensionsBasis (pension kinderzuschuss bonus ausgleichszulage : Nat) : Nat := pension + kinderzuschuss + bonus + ausgleichszulage

/-- § 29 Abs 2: An die Krankenversicherung zu überweisen sind 196 % der Einbehalte ohne jene von nach § 8 Abs 1 Z 1 lit d ASVG
    Pflichtversicherten, in Hundertstel Cent.
    @key p29/abs2 -/
def ueberweisungMal100 (einbehalte davonLitD : Nat) : Nat := (einbehalte - davonLitD) * 196

/-- § 422 (zu § 29 Abs 2): Kürzung der Überweisung in den Jahren 2026 bis 2030 in Zehntel Millionen Euro. -/
def ueberweisungKuerzung : Nat → Nat
  | 2026 => 477 | 2027 => 499 | 2028 => 521 | 2029 => 534 | 2030 => 556 | _ => 0

/-- § 29a Abs 1: Ist auch von der ausländischen Rente der Beitrag nach § 29 Abs 1 zu entrichten? Nur, wenn die Rente von der VO (EG)
    883/2004 mit 987/2009, der VO (EWG) 1408/71 mit 574/72 oder einem Abkommen mit Krankenversicherung erfasst ist und ein Anspruch
    auf Leistungen der Krankenversicherung besteht.
    @key p29a/abs1/satz1
    @key p29a/abs1/strich1
    @key p29a/abs1/strich2
    @key p29a/abs1/strich3
    @key p29a/abs1/s1/satz1 -/
def auslandsRentePflicht (vo883 vo1408 abkommenKv leistungsanspruch : Bool) : Bool :=
  (vo883 || vo1408 || abkommenKv) && leistungsanspruch

/-- § 29a Abs 1 Schlussteil Satz 2: Fällig, wenn die Rente nach den Gesetzen auszuzahlen ist; eine Vereinbarung mit dem
    ausländischen Träger ändert daran nichts.
    @key p29a/abs1/s1/satz2 -/
def auslandsBeitragFaellig (gesetzlicherAuszahltag : Datum) (_abweichendVereinbart : Option Datum) : Datum := gesetzlicherAuszahltag

/-- § 29a Abs 2 Satz 4 und 5: Zuständig ist der Träger der Eigenpension; kommen noch mehrere in Betracht, nacheinander ASVG, GSVG,
    BSVG.
    @key p29a/abs2/satz4
    @key p29a/abs2/satz5 -/
def zustaendig (asvg gsvg bsvg : Bool) : Option Nat :=
  if asvg then some 1 else if gsvg then some 2 else if bsvg then some 3 else none

/-- Wie der Beitrag aus der ausländischen Rente eingehoben wird. -/
structure Einhebung where
  vonPension : Nat
  vorzuschreiben : Nat
  deriving DecidableEq, Repr

/-- § 29a Abs 3, 4 und 5: Neben einer inländischen Pension wird von ihr einbehalten; reicht sie nicht, ist der Rest vorzuschreiben,
    außer die Rente fällt unter die VO 1408/71; ohne inländische Pension wird ganz vorgeschrieben (Cent).
    @key p29a/abs3/satz1
    @key p29a/abs4
    @key p29a/abs5/satz1 -/
def einhebung (inlandPension : Option Nat) (vo1408 : Bool) (beitrag : Nat) : Einhebung :=
  match inlandPension with
  | none => ⟨0, beitrag⟩
  | some p => ⟨min beitrag p, if vo1408 then 0 else beitrag - p⟩

/-- § 29a Abs 3 Satz 2 und 3: Beiträge aus Vormonaten werden bis insgesamt zehn Euro einbehalten, darüber vorgeschrieben (alles,
    Lesart).
    @key p29a/abs3/satz2
    @key p29a/abs3/satz3 -/
def vormonate (summe : Nat) : Einhebung := if summe ≤ 1000 then ⟨summe, 0⟩ else ⟨0, summe⟩

/-- § 29a Abs 5 Satz 2: Die Vorschreibung darf in längeren Abständen erfolgen, mindestens einmal jährlich.
    @key p29a/abs5/satz2 -/
def vorschreibungsAbstandZulaessig (monate : Nat) : Bool := decide (1 ≤ monate ∧ monate ≤ 12)

/-- § 35 Abs 7: Bezieher einer ausländischen Rente schulden die nach § 29a Abs 4 und 5 zu entrichtenden Beiträge selbst.
    @key p35/abs7 -/
def schuldetSelbst (e : Einhebung) : Nat := e.vorzuschreiben

/-! ## § 30: Weiterversicherung in der Krankenversicherung -/

/-- § 30 Abs 1 und 2: Beitragsgrundlage: die Höchstbeitragsgrundlage, auf Antrag (des Versicherten oder, in den Fällen der Z 2 und 3,
    der Ehegattin oder Partnerin) niedriger, wenn gerechtfertigt, nicht unter der Mindestbeitragsgrundlage. `none`, wenn die
    Rechtfertigung offen ist.
    @key p30/abs1
    @key p30/abs2/satz1
    @key p30/abs2/z1
    @key p30/abs2/z2
    @key p30/abs2/z3/satz1 -/
def weiterKvBgl (hoechst mind beantragt : Nat) (antrag : Bool) (gerechtfertigt : Wertung) : Option Nat :=
  if !antrag then some hoechst
  else match gerechtfertigt with
    | .ja => some (max mind (min beantragt hoechst))
    | .nein => some hoechst
    | .offen => none

/-- § 30 Abs 2 Z 3 Satz 2: Die Herabsetzung wirkt ab Beginn, wenn der Antrag zugleich oder in der Frist des § 8 gestellt wird, sonst ab
    dem folgenden Monatsersten. Ob die Frist des § 8 gewahrt ist, ist Eingabe.
    @key p30/abs2/z3/satz2 -/
def herabsetzungAb (beginn antragstag : Datum) (mitAntragOderInFrist : Bool) : Datum :=
  if mitAntragOderInFrist then beginn
  else if antragstag.monat = 12 then ⟨antragstag.jahr + 1, 1, 1⟩ else ⟨antragstag.jahr, antragstag.monat + 1, 1⟩

/-- § 30 Abs 2 Z 3 Satz 2 und § 33 Abs 3 Satz 2: Die Herabsetzung gilt bis zum Ablauf des nächstfolgenden Kalenderjahres. -/
def herabsetzungBis (jahr : Nat) : Datum := ⟨jahr + 1, 12, 31⟩

/-- § 30 Abs 2 Z 3 Satz 3 und 4 (und § 33 Abs 3 Satz 3 bis 5): Bei Änderung der wirtschaftlichen Verhältnisse wird auf Antrag oder von
    Amts wegen bis zum Abs-1-Betrag erhöht; die Erhöhung wirkt nur für die Zukunft (Tag nach `bisher`).
    @key p30/abs2/z3/satz3
    @key p30/abs2/z3/satz4
    @key p33/abs3/satz3
    @key p33/abs3/satz4
    @key p33/abs3/satz5 -/
def erhoehteBgl (abs1Betrag neu herabgesetzt : Nat) (aenderung : Bool) (stichtag wirksam : Datum) : Nat :=
  if aenderung && stichtag.lt wirksam then max herabgesetzt (min neu abs1Betrag) else herabgesetzt

/-- § 30 Abs 3 lit a und b und § 33 Abs 4: Solange das Nettoeinkommen des Unterhaltspflichtigen nicht nachgewiesen ist, ist während
    der Ehe eine Herabsetzung nicht gerechtfertigt (`none`), nach der Scheidung ein Unterhalt von 25 % der monatlichen
    Höchstbeitragsgrundlage anzunehmen.
    @key p30/abs3/satz1
    @key p30/abs3/lita
    @key p30/abs3/litb
    @key p33/abs4 -/
def unterhaltAnzunehmen (eheBesteht : Bool) (hbgMonat : Nat) : Option Nat :=
  if eheBesteht then none else some (hbgMonat / 4)

/-- § 30 Abs 3 Schlussteil: Ist die Forderung trotz Zwangsmaßnahmen uneinbringlich oder die Verfolgung aussichtslos, zählt nur ein
    Vierzehntel der jährlich tatsächlich zufließenden Unterhaltsleistung; sonst sagt der Satz nichts (`none`).
    @key p30/abs3/s1 -/
def unterhaltZurechnungMal14 (uneinbringlichOderAussichtslos : Bool) (jaehrlichTatsaechlich : Nat) : Option (Nat × Nat) :=
  if uneinbringlichOderAussichtslos then some (jaehrlichTatsaechlich, 14) else none

/-- Beide Lesarten des Satzes der Weiterversicherten in Zehntausendstel Cent. -/
structure Satz30 where
  gesamt765 : Nat
  selbst68 : Nat
  deriving DecidableEq, Repr

/-- § 30 Abs 4: Beitrag mit dem für Pflichtversicherte geltenden Beitragssatz (7,65 % oder, als Gegenlesart, 6,8 %).
    @key p30/abs4 -/
def weiterKvBeitrag (bgl : Nat) : Satz30 := ⟨bgl * GSVG.Beitrag.kvGesamt, bgl * GSVG.Beitrag.kvSelbst⟩

/-! ## §§ 31, 32: Zusatz- und Familienversicherung -/

/-- § 31 Abs 1 und 2 Satz 2 und 3: Zulässig ist ein Satzungsbeitrag bis 100 % des Pflichtbeitrags aus der vorläufigen Grundlage;
    ein Mindestbeitrag darf erforderlichenfalls festgesetzt werden.
    @key p31/abs1
    @key p31/abs2/satz2
    @key p31/abs2/satz3 -/
def zusatzBeitragZulaessig (satzungsBeitrag pflichtBeitragVorlaeufig : Nat) : Bool :=
  decide (satzungsBeitrag ≤ pflichtBeitragVorlaeufig)

/-- § 32 Abs 1 und 2 Satz 1: Familien- oder Partnerbeitrag: vor dem 18. Geburtstag 25 %, danach 100 % des Beitrags des
    Pflichtversicherten.
    @key p32/abs1
    @key p32/abs2/satz1 -/
def familienBeitragProzent (alter : Nat) : Nat := if alter < 18 then 25 else 100

/-- § 32 Abs 2 Satz 2: Bei pensionierten Pflichtversicherten gelten die Sätze des § 27 Abs 1 Z 1 auf die Pension samt Zuschüssen
    und Ausgleichszulage; in Millionstel Cent.
    @key p32/abs2/satz2 -/
def familienBeitragPension (alter pensionSamtZuschuessen : Nat) : Nat :=
  pensionSamtZuschuessen * GSVG.Beitrag.kvGesamt * familienBeitragProzent alter

/-! ## § 32a: Selbstversicherte für Bildungszeiten (§ 13a) -/

/-- § 32a Abs 1 Satz 1 und 2: Das Dreißigfache der täglichen Höchstbeitragsgrundlage nach § 45 Abs 1 ASVG des Jahres, bei späterer
    Entrichtung mal dem Produkt der Aufwertungszahlen (`produktMal1000000`, 1000000 = ohne Aufwertung), in Millionstel Cent.
    @key p32a/abs1/satz1
    @key p32a/abs1/satz2 -/
def selbstversichertBglMal1000000 (hbgTag produktMal1000000 : Nat) : Nat := 30 * hbgTag * produktMal1000000

/-- § 32a Abs 2: 22,8 % der Grundlage (in Zehntausendstel des Betrags).
    @key p32a/abs2 -/
def selbstversichertBeitrag (bgl : Nat) : Nat := bgl * GSVG.Beitrag.pvGesamt

/-- § 32a Abs 3: Bei Überschneidung mit anderen Beitragszeiten ist die Grundlage so festzusetzen, dass die Summe die monatliche
    Höchstbeitragsgrundlage (§ 48) nicht übersteigt.
    @key p32a/abs3 -/
def selbstversichertGedeckelt (hbgMonat andere eigene : Nat) : Nat := min eigene (hbgMonat - andere)

/-! ## § 33: Weiter- und Höherversicherung in der Pensionsversicherung -/

/-- § 33 Abs 1 und 2: Ein Zwölftel der Summe der Grundlagen des letzten Jahres vor dem Ausscheiden (vorläufige gelten als endgültige),
    gedeckelt mit der Höchstbeitragsgrundlage jenes Jahres, mal dem Faktor Höchstbeitragsgrundlage jetzt durch jene (auf Cent
    abgerundet, Annahme).
    @key p33/abs1/satz1
    @key p33/abs1/satz2
    @key p33/abs2 -/
def weiterPvBgl (summeVorjahr hbgVorjahr hbgJetzt : Nat) : Nat :=
  if hbgVorjahr = 0 then 0 else min (summeVorjahr / 12) hbgVorjahr * hbgJetzt / hbgVorjahr

/-- § 33 Abs 3 Satz 1: Auf Antrag niedriger, wenn gerechtfertigt, nicht unter der Mindestbeitragsgrundlage; `none` bei offener
    Rechtfertigung.
    @key p33/abs3/satz1
    @key p33/abs3/satz2 -/
def weiterPvHerabsetzung (grundlage mind beantragt : Nat) (antrag : Bool) (gerechtfertigt : Wertung) : Option Nat :=
  if !antrag then some grundlage
  else match gerechtfertigt with
    | .ja => some (max mind (min beantragt grundlage))
    | .nein => some grundlage
    | .offen => none

/-- § 33 Abs 5: Jährliche Anpassung mit dem Verhältnis der Höchstbeitragsgrundlagen, auf Cent gerundet, nicht unter dem Mindest- und
    nicht über dem Höchstbetrag.
    @key p33/abs5/satz1
    @key p33/abs5/satz2
    @key p33/abs5/satz3 -/
def angepasst (betrag hbgVorjahr hbgJahr mind : Nat) : Nat :=
  if hbgVorjahr = 0 then betrag
  else min hbgJahr (max mind ((2 * betrag * hbgJahr + hbgVorjahr) / (2 * hbgVorjahr)))

/-- § 33 Abs 6 und § 33 Abs 9 Satz 1: Beitrag 22,8 %, in Zehntausendstel des Betrags; bei Pflege eines nahen Angehörigen ab
    Pflegegeldstufe 3 trägt ihn der Bund, je Pflegefall nur für eine Person.
    @key p33/abs6 -/
def weiterPvBeitrag (bgl : Nat) : Nat := bgl * GSVG.Beitrag.pvGesamt

/-- Wer die Weiterversicherungsbeiträge trägt. -/
inductive Zahler where
  | versicherte
  | bund
  deriving DecidableEq, Repr

/-- § 33 Abs 8 Satz 1 und Abs 9 Satz 1 und 2: Bund, wenn nach § 12 für die Pflege ausgeschieden, Stufe 3 oder höher, Arbeitskraft
    gänzlich beansprucht und nicht schon für diesen Pflegefall eine andere Person begünstigt.
    @key p33/abs9/satz1
    @key p33/abs9/satz2 -/
def weiterPvSchuldner (nachP12 pflegeNaherAngehoeriger gaenzlich andereSchonBeguenstigt : Bool) (pflegestufe : Nat) : Zahler :=
  if nachP12 && pflegeNaherAngehoeriger && gaenzlich && !andereSchonBeguenstigt && decide (3 ≤ pflegestufe) then .bund
  else .versicherte

/-- § 33 Abs 7: Der jährliche Höherversicherungsbeitrag darf sechs Siebentel der doppelten Höchstbeitragsgrundlage nicht
    übersteigen (`hbgMonat` ist die monatliche nach § 48).
    @key p33/abs7 -/
def hoeherversicherungZulaessig (hbgMonat jahresbeitrag : Nat) : Bool := decide (7 * jahresbeitrag ≤ 12 * hbgMonat)

/-- § 33 Abs 8 Satz 2: Weiterversicherungsbeiträge sind zu Monatsbeginn fällig.
    @key p33/abs8/satz2 -/
def weiterPvFaellig (jahr monat : Nat) : Datum := ⟨jahr, monat, 1⟩

/-- § 33 Abs 8 Satz 3: Höherversicherung spätestens am 31. Dezember des Jahres, für das sie gilt.
    @key p33/abs8/satz3 -/
def hoeherversicherungBis (jahr : Nat) : Datum := ⟨jahr, 12, 31⟩

/-! ## § 33a: Erstattung von Nachkaufbeiträgen -/

/-- § 33a Abs 1 Satz 1 und Abs 2: Erstattet wird, was nicht anspruchs- oder leistungswirksam wird; Beiträge für Hochschul- und
    Ausbildungsmonate (§ 116 Abs 9 Z 2) gehen dabei vor. Ausgegeben: erstattete Hochschul- und andere Beiträge aus den
    unwirksamen Monaten (`unwirksamBetrag` in Cent).
    @key p33a/abs1/satz1
    @key p33a/abs2 -/
def erstattung33a (hochschul andere unwirksamBetrag : Nat) : Nat × Nat :=
  (min hochschul unwirksamBetrag, min andere (unwirksamBetrag - hochschul))

/-- § 33a Abs 1 Satz 2: von Amts wegen innerhalb eines Jahres ab Rechtskraft der Zuerkennung der Leistung.
    @key p33a/abs1/satz2 -/
def erstattungsFristEnde (rechtskraft : Datum) : Datum := rechtskraft.plusJahre 1

/-- § 33a Abs 3: Die Beiträge sind mit dem Aufwertungsfaktor zum Stichtag aufzuwerten (`faktorMal1000`); mit der Erstattung
    erlöschen die Ansprüche.
    @key p33a/abs3/satz1 -/
def aufgewertetMal1000 (beitrag faktorMal1000 : Nat) : Nat := beitrag * faktorMal1000

/-- § 33a Abs 3 Satz 2: Aus erstatteten Beiträgen bleibt kein Anspruch.
    @key p33a/abs3/satz2 -/
def anspruchBleibt (erstattet : Bool) : Bool := !erstattet

/-! ## § 34: Beitrag des Bundes -/

/-- § 34 Abs 1: Beitrag des Bundes: Überschuss der Aufwendungen über die Erträge, ohne Ausgleichszulagen und Leistungen für
    Kriegsgefangene (bei den Aufwendungen) sowie ohne Bundesbeitrag und deren Ersätze (bei den Erträgen).
    @key p34/abs1/satz1
    @key p34/abs1/satz2 -/
def bundesbeitrag (aufwendungen ausgleichUndKriegsgefangene ertraege bundesbeitragImErtrag ersaetze : Nat) : Nat :=
  (aufwendungen - ausgleichUndKriegsgefangene) - (ertraege - bundesbeitragImErtrag - ersaetze)

/-- Befund: 6 % im Inland; keine Waisenpension, nicht bei Ausnahme nach § 4; 5,1 % für 2025 mit Ausgleichszulage ohne Bonus. -/
theorem pensionisten_beispiele :
    einbehaltBp 2026 ⟨false, true, true, false, false, false⟩ = 600 ∧
    einbehaltBp 2026 ⟨false, true, false, true, false, false⟩ = 600 ∧
    einbehaltBp 2025 ⟨false, true, true, false, false, true⟩ = 510 ∧
    einbehaltBp 2026 ⟨false, true, true, false, false, true⟩ = 600 ∧
    einbehaltBp 2025 ⟨false, true, true, false, false, false⟩ = 600 ∧
    einbehaltBp 2026 ⟨true, true, true, false, false, false⟩ = 0 ∧
    einbehaltBp 2026 ⟨false, false, true, false, false, false⟩ = 0 ∧
    einbehaltBp 2026 ⟨false, true, false, false, false, false⟩ = 0 ∧
    einbehaltBp 2026 ⟨false, true, true, false, true, false⟩ = 0 ∧
    pensionsBasis 100000 5000 1000 2000 = 108000 ∧ ueberweisungMal100 10000 2000 = 1568000 := by
  decide

/-- Befund: Unter 18 ein Viertel, ab 18 der ganze Beitrag. -/
theorem familie_beispiele :
    familienBeitragProzent 17 = 25 ∧ familienBeitragProzent 18 = 100 ∧ familienBeitragPension 17 100000 = 1912500000 ∧
    familienBeitragPension 18 100000 = 7650000000 := by
  decide

/-- Befund: 2026 sind sechs Siebentel der doppelten Höchstbeitragsgrundlage (8 085 Euro im Monat) 13 860 Euro im Jahr. -/
theorem hoeherversicherung_deckel_2026 :
    hoeherversicherungZulaessig 808500 1386000 = true ∧ hoeherversicherungZulaessig 808500 1386001 = false := by
  decide

/-- Befund: Beitragsgrundlage der Weiterversicherung, ihre Anpassung und der Bund als Zahler bei Pflege. -/
theorem weiter_pv_beispiele :
    weiterPvBgl 3600000 808500 808500 = 300000 ∧ weiterPvBgl 3600000 693000 808500 = 350000 ∧
    weiterPvBgl 12000000 808500 864500 = 864500 ∧ weiterPvBgl 3600000 0 808500 = 0 ∧
    angepasst 300000 808500 864500 55110 = 320779 ∧ angepasst 30000 808500 864500 55110 = 55110 ∧
    angepasst 808500 808500 864500 55110 = 864500 ∧ angepasst 300000 0 864500 55110 = 300000 ∧
    weiterPvBeitrag 300000 = 684000000 ∧
    weiterPvSchuldner true true true false 3 = .bund ∧ weiterPvSchuldner true true true false 2 = .versicherte ∧
    weiterPvSchuldner true true true true 3 = .versicherte ∧ weiterPvSchuldner true true false false 3 = .versicherte ∧
    weiterPvSchuldner false true true false 3 = .versicherte ∧ weiterPvSchuldner true false true false 3 = .versicherte ∧
    weiterPvFaellig 2027 3 = ⟨2027, 3, 1⟩ ∧ hoeherversicherungBis 2027 = ⟨2027, 12, 31⟩ := by
  decide

example : weiterKvBgl 808500 55110 300000 false .ja = some 808500 ∧ weiterKvBgl 808500 55110 300000 true .ja = some 300000 ∧
    weiterKvBgl 808500 55110 100 true .ja = some 55110 ∧ weiterKvBgl 808500 55110 900000 true .ja = some 808500 ∧
    weiterKvBgl 808500 55110 300000 true .nein = some 808500 ∧ weiterKvBgl 808500 55110 300000 true .offen = none ∧
    weiterPvHerabsetzung 500000 55110 300000 false .ja = some 500000 ∧ weiterPvHerabsetzung 500000 55110 300000 true .ja = some 300000 ∧
    weiterPvHerabsetzung 500000 55110 100 true .ja = some 55110 ∧ weiterPvHerabsetzung 500000 55110 900000 true .ja = some 500000 ∧
    weiterPvHerabsetzung 500000 55110 300000 true .nein = some 500000 ∧
    weiterPvHerabsetzung 500000 55110 300000 true .offen = none := by decide

example : herabsetzungAb ⟨2027, 3, 1⟩ ⟨2027, 5, 20⟩ true = ⟨2027, 3, 1⟩ ∧ herabsetzungAb ⟨2027, 3, 1⟩ ⟨2027, 5, 20⟩ false = ⟨2027, 6, 1⟩ ∧
    herabsetzungAb ⟨2027, 3, 1⟩ ⟨2027, 12, 2⟩ false = ⟨2028, 1, 1⟩ ∧ herabsetzungBis 2027 = ⟨2028, 12, 31⟩ := by decide

example : erhoehteBgl 808500 600000 300000 true ⟨2027, 5, 1⟩ ⟨2027, 6, 1⟩ = 600000 ∧
    erhoehteBgl 808500 900000 300000 true ⟨2027, 5, 1⟩ ⟨2027, 6, 1⟩ = 808500 ∧
    erhoehteBgl 808500 600000 300000 true ⟨2027, 5, 1⟩ ⟨2027, 5, 1⟩ = 300000 ∧
    erhoehteBgl 808500 600000 300000 false ⟨2027, 5, 1⟩ ⟨2027, 6, 1⟩ = 300000 ∧
    unterhaltAnzunehmen true 808500 = none ∧ unterhaltAnzunehmen false 808500 = some 202125 ∧
    unterhaltZurechnungMal14 true 140000 = some (140000, 14) ∧ unterhaltZurechnungMal14 false 140000 = none ∧
    weiterKvBeitrag 808500 = ⟨618502500, 549780000⟩ := by decide

example : beitragspflichtRuht true false = true ∧ beitragspflichtRuht true true = false ∧ beitragspflichtRuht false false = false ∧
    bundPauschale 2 9602 1 100 = 19304 ∧ ueberweisungKuerzung 2025 = 0 ∧ ueberweisungKuerzung 2026 = 477 ∧
    ueberweisungKuerzung 2027 = 499 ∧ ueberweisungKuerzung 2028 = 521 ∧ ueberweisungKuerzung 2029 = 534 ∧
    ueberweisungKuerzung 2030 = 556 ∧ ueberweisungKuerzung 2031 = 0 := by decide

example : auslandsRentePflicht true false false true = true ∧ auslandsRentePflicht false true false true = true ∧
    auslandsRentePflicht false false true true = true ∧ auslandsRentePflicht false false false true = false ∧
    auslandsRentePflicht true false false false = false ∧
    auslandsBeitragFaellig ⟨2027, 1, 5⟩ (some ⟨2027, 2, 5⟩) = ⟨2027, 1, 5⟩ ∧ zustaendig true true true = some 1 ∧
    zustaendig false true true = some 2 ∧ zustaendig false false true = some 3 ∧ zustaendig false false false = none ∧
    einhebung (some 1000) false 1500 = ⟨1000, 500⟩ ∧ einhebung (some 1000) true 1500 = ⟨1000, 0⟩ ∧
    einhebung (some 2000) false 1500 = ⟨1500, 0⟩ ∧ einhebung none false 1500 = ⟨0, 1500⟩ ∧ vormonate 1000 = ⟨1000, 0⟩ ∧
    vormonate 1001 = ⟨0, 1001⟩ ∧ vorschreibungsAbstandZulaessig 12 = true ∧ vorschreibungsAbstandZulaessig 13 = false ∧
    vorschreibungsAbstandZulaessig 0 = false ∧ schuldetSelbst (einhebung none false 1500) = 1500 := by decide

example : zusatzBeitragZulaessig 100 100 = true ∧ zusatzBeitragZulaessig 101 100 = false ∧
    selbstversichertBglMal1000000 23100 1000000 = 693000000000 ∧ selbstversichertBeitrag 693000 = 1580040000 ∧
    selbstversichertGedeckelt 808500 500000 693000 = 308500 ∧ selbstversichertGedeckelt 808500 0 693000 = 693000 ∧
    erstattung33a 1000 500 700 = (700, 0) ∧ erstattung33a 1000 500 1200 = (1000, 200) ∧ erstattung33a 1000 500 2000 = (1000, 500) ∧
    erstattungsFristEnde ⟨2027, 3, 1⟩ = ⟨2028, 3, 1⟩ ∧ aufgewertetMal1000 1000 1046 = 1046000 ∧ anspruchBleibt true = false ∧
    anspruchBleibt false = true := by decide

example : bundesbeitrag 1000 100 700 200 50 = 450 ∧ bundesbeitrag 500 100 700 200 50 = 0 := by decide

/-- § 29a Abs 1: Eine Vereinbarung mit dem ausländischen Träger verschiebt die Fälligkeit nicht. -/
theorem vereinbarung_unerheblich (tag : Datum) (a b : Option Datum) :
    auslandsBeitragFaellig tag a = auslandsBeitragFaellig tag b := rfl

/-- Randfälle: monatliche Vorschreibung ist zulässig; Weiterversicherungsgrundlage bei Höchstgrundlage 1 Cent. -/
example : vorschreibungsAbstandZulaessig 1 = true ∧ weiterPvBgl 24 1 5 = 5 := by decide

end AustrianLawLean.GSVG.BeitraegeWeitere
