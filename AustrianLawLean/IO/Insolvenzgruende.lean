import AustrianLawLean.Grundlagen.Datum

/-!
# Insolvenzgründe und Antragspflicht (§§ 66, 67, 69 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026. IO § 66 (`NOR40236929`), § 67 (`NOR40236930`),
§ 69 (`NOR40236931`).

Zitate:
* **§ 66 Abs 1 und 2 IO:** „Die Eröffnung des Insolvenzverfahrens setzt voraus, daß der Schuldner
  zahlungsunfähig ist.“ „Zahlungsunfähigkeit ist insbesondere anzunehmen, wenn der Schuldner seine
  Zahlungen einstellt.“
* **§ 66 Abs 3 IO:** „Zahlungsunfähigkeit setzt nicht voraus, daß Gläubiger andrängen. Der Umstand, daß
  der Schuldner Forderungen einzelner Gläubiger ganz oder teilweise befriedigt hat oder noch befriedigen
  kann, begründet für sich allein nicht die Annahme, daß er zahlungsfähig ist.“
* **§ 67 Abs 1 IO:** „Die Eröffnung des Insolvenzverfahrens über eingetragene Personengesellschaften,
  bei denen kein unbeschränkt haftender Gesellschafter eine natürliche Person ist, über das Vermögen
  juristischer Personen und über Verlassenschaften findet, soweit besondere Gesetze nichts anderes
  bestimmen, auch bei Überschuldung statt.“
* **§ 67 Abs 3 IO:** „Bei der Prüfung, ob rechnerische Überschuldung vorliegt, sind Verbindlichkeiten“ […]
  „auch solche aus Eigenkapital ersetzenden Leistungen“ […] „dann nicht zu berücksichtigen, wenn der
  Gläubiger erklärt, dass er Befriedigung erst nach Beseitigung eines negativen Eigenkapitals (§ 225 Abs.
  1 HGB) oder im Fall der Liquidation nach Befriedigung aller Gläubiger begehrt und dass wegen dieser
  Verbindlichkeiten kein Insolvenzverfahren eröffnet zu werden braucht.“
* **§ 69 Abs 2 IO:** „Liegen die Voraussetzungen für die Eröffnung des Insolvenzverfahrens (§§ 66 und
  67) vor, so ist diese ohne schuldhaftes Zögern, spätestens aber sechzig Tage nach dem Eintritt der
  Zahlungsunfähigkeit zu beantragen. Schuldhaft verzögert ist der Antrag nicht, wenn die Eröffnung eines
  Sanierungsverfahrens mit Eigenverwaltung sorgfältig betrieben worden ist.“
* **§ 69 Abs 2a IO:** „Bei einer durch eine Naturkatastrophe (Hochwasser, Lawine, Schneedruck,
  Erdrutsch, Bergsturz, Orkan, Erdbeben Epidemie, Pandemie oder ähnliche Katastrophe vergleichbarer
  Tragweite) eingetretenen Zahlungsunfähigkeit verlängert sich die Frist des Abs. 2 auf 120 Tage.“
* **§ 69 Abs 3 Satz 1 IO:** „Die Verpflichtung nach Abs. 2 trifft natürliche Personen, die
  unbeschränkt haftenden Gesellschafter und Liquidatoren einer eingetragenen Personengesellschaft und
  die organschaftlichen Vertreter juristischer Personen.“
* **§ 69 Abs 3a Satz 1 IO:** „Hat eine inländische oder ausländische Kapitalgesellschaft keine
  organschaftlichen Vertreter, so trifft die Verpflichtung nach Abs. 2 den Gesellschafter, der mit einem
  Anteil von mehr als der Hälfte am Stammkapital beteiligt ist.“
* **§ 69 Abs 5 IO:** „Die Insolvenzgläubiger können Schadenersatzansprüche wegen einer Verschlechterung
  der Insolvenzquote infolge einer Verletzung der Verpflichtung nach Abs. 2 erst nach Rechtskraft der
  Aufhebung des Insolvenzverfahrens geltend machen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "IO §66"`, `"IO §67"` (keine Treffer unter diesem Kürzel, daher die Altnorm
`"KO §67"`), `"IO §69"`, jeweils Gericht `Justiz`.
* **OGH RS0064528** (ECLI:AT:OGH0002:1983:RS0064528), im Wortlaut: »Zahlungsunfähigkeit liegt vor, wenn
  der Schuldner objektiv generell mangels bereiter Mittel nicht nur vorübergehend außerstande ist,
  fällige Geldforderungen regelmäßig zu erfüllen.« Das Modell macht daraus den Parameter
  `mittelFehlenDauerhaft` (ob das so ist, ist Tatsachenfrage; ein Rechenschema dafür gibt es nicht).
* **OGH RS0064962** (ECLI:AT:OGH0002:1986:RS0064962), im Wortlaut: »Eine insolvenzrechtlich bedeutsame
  Überschuldung (einer Kapitalgesellschaft) ist nicht schon beim Überwiegen der Passiven über die
  Aktiven anzunehmen. Die rein rechnerische Überschuldungsprüfung ist durch eine Fortbestehensprognose
  zu ergänzen«. Das Modell macht daraus den Parameter `fortbestehensprognosePositiv`; der Rechtssatz
  verlangt für eine positive Prognose eine überwiegende Wahrscheinlichkeit (RS0064989), die das Modell
  nicht berechnet. Die Rechtssätze sind zu § 67 KO ergangen; § 67 IO entspricht ihm, die Übertragung ist
  eine **Anwendung**.
* **OGH RS0122035** (ECLI:AT:OGH0002:2007:RS0122035) zu § 69 Abs 2: Der Schutzzweck der Antragspflicht
  umfasst auch den Schutz von Neugläubigern vor Vertrauensschäden bei einer Gesellschaftsbeteiligung
  nach dem für die Antragspflicht maßgebenden Zeitpunkt (nicht modelliert).
* **OGH RS0135471** (ECLI:AT:OGH0002:2025:RS0135471): Dem Insolvenzverwalter fehlt (auch unter Bedachtnahme
  auf § 69 Abs 5 IO) die Aktivlegitimation für die Geltendmachung des Quotenschadens während des
  anhängigen Insolvenzverfahrens.
Zur Frage, ob ein sorgfältig betriebenes Sanierungsverfahren die 60-Tage-Grenze verlängert, fanden sich
in den abgefragten Rechtssätzen keine Aussagen.

## Befunde

* **Teilzahlungen und stille Gläubiger ändern nichts (`zahlungsunfaehig_unabhaengig_von_abs3`):** Ob
  Gläubiger andrängen oder einzelne Gläubiger befriedigt wurden, verändert im Modell die Beurteilung der
  Zahlungsunfähigkeit nicht (§ 66 Abs 3).
* **Negatives Eigenkapital allein ist keine Überschuldung (`ueberschuldet_braucht_negative_prognose`,
  `beispiele_ueberschuldung`):** Überschuldung im Sinn der Rechtsprechung braucht zur rechnerischen
  Überschuldung zusätzlich eine negative Fortbestehensprognose; bei positiver Prognose ist die Gesellschaft
  trotz Passiva über Aktiva nicht überschuldet.
* **Rangrücktritt kann nie schaden (`rangruecktritt_hilft`):** Ein höherer Rangrücktritt (§ 67 Abs 3)
  macht die rechnerische Überschuldung nie wahrscheinlicher.
* **Sechzig Tage, hundertzwanzig bei Naturkatastrophe (`frist_sechzig_tage`,
  `katastrophe_verlaengert`):** Ein Antrag am 60. Tag nach Eintritt der Zahlungsunfähigkeit ist, wenn nicht
  schuldhaft verzögert, noch rechtzeitig, am 61. Tag nicht mehr; bei einer Naturkatastrophe als Ursache
  gelten 120 Tage, und was bei 60 Tagen rechtzeitig ist, bleibt es.
* **Sanierungsversuch und Frist (`sanierung_verlaengert_frist_nicht`):** Nach dem Wortlaut nimmt § 69
  Abs 2 Satz 2 einem sorgfältig betriebenen Sanierungsverfahren nur das „schuldhafte Zögern“; die Grenze
  von sechzig Tagen steht daneben. Im Modell ist ein Antrag am 61. Tag deshalb auch dann verspätet.
  Ob die Rechtsprechung das ebenso sieht, ist ungeprüft.

**Annahmen:** (1) Zeitpunkte sind ganze Tage seit einem Bezugstag; „sechzig Tage nach dem Eintritt“ heißt
„höchstens 60 Tage später“. (2) Die Frist des § 69 Abs 2 spricht von Zahlungsunfähigkeit; für die
Überschuldung gilt sie über § 67 Abs 2 sinngemäß, im Modell zählt der Tag des Eintritts des
Eröffnungsgrunds. (3) Geldbeträge in Cent.

## Nicht modelliert

* Wann Zahlungsunfähigkeit tatsächlich eintritt (Tatsachenfrage), die Abgrenzung von der Zahlungsstockung
  und die Prognose zur Fortbestehensprognose (Parameter). Die Bewertung von Aktiva und Passiva (Fortführungs-
  oder Liquidationswerte).
* Drohende Zahlungsunfähigkeit (§ 167 Abs 2 nur in `Sanierung`), Gläubigerantrag, Rechtsform und Personenkreis der
  Antragspflicht (§ 67 Abs 1, § 69 Abs 1, 3 und 4, § 70: `IO.Eroeffnungsantrag`),
  Verschulden und Schaden bei Verletzung (§ 69 Abs 5 nur als Zeitpunkt), Schutzzweck gegenüber
  Neugläubigern (RS0122035), strafrechtliche Folgen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 66, 67, 69 IO, OGH RS0064528, RS0064962 | `zahlungsunfaehig_unabhaengig_von_abs3`, `ueberschuldet_braucht_negative_prognose`, `rangruecktritt_hilft`, `frist_sechzig_tage`, `katastrophe_verlaengert`, `sanierung_verlaengert_frist_nicht`

namespace AustrianLawLean.IO.Insolvenzgruende

/-! ## Zahlungsunfähigkeit (§ 66) -/

/-- Die Zahlungslage des Schuldners, wie sie das Gericht feststellt. -/
structure Zahlungslage where
  /-- § 66 Abs 2: Der Schuldner stellt seine Zahlungen ein. -/
  zahlungenEingestellt : Bool
  /-- OGH RS0064528: Der Schuldner ist mangels bereiter Mittel nicht nur vorübergehend außerstande,
      fällige Geldforderungen regelmäßig zu erfüllen (also keine bloße Zahlungsstockung). -/
  mittelFehlenDauerhaft : Bool
  /-- § 66 Abs 3 Satz 1: Gläubiger drängen an. Ohne Einfluss. -/
  glaeubigerDraengen : Bool
  /-- § 66 Abs 3 Satz 2: Der Schuldner hat einzelne Gläubiger ganz oder teilweise befriedigt oder kann
      es noch. Ohne Einfluss. -/
  einzelneBefriedigt : Bool
  deriving DecidableEq, Repr

/-- § 66 Abs 1 und 2 IO mit OGH RS0064528: zahlungsunfähig ist, wer seine Zahlungen einstellt oder
    dauerhaft außerstande ist, fällige Geldforderungen regelmäßig zu erfüllen. Das Andrängen von
    Gläubigern und die Befriedigung einzelner Gläubiger spielen nach § 66 Abs 3 keine Rolle.
    * @key p66/abs1
    * @key p66/abs2 -/
def zahlungsunfaehig (l : Zahlungslage) : Bool :=
  l.zahlungenEingestellt || l.mittelFehlenDauerhaft

/-- Befund (§ 66 Abs 3): Ob Gläubiger andrängen oder einzelne Gläubiger befriedigt wurden, ändert an der
    Zahlungsunfähigkeit nichts.
    * @key p66/abs3/satz1
    * @key p66/abs3/satz2 -/
theorem zahlungsunfaehig_unabhaengig_von_abs3 (l : Zahlungslage) (a b : Bool) :
    zahlungsunfaehig { l with glaeubigerDraengen := a, einzelneBefriedigt := b } = zahlungsunfaehig l :=
  rfl

/-! ## Überschuldung (§ 67) -/

/-- Welche Schuldner auch bei Überschuldung ein Insolvenzverfahren eröffnen können (§ 67 Abs 1). -/
inductive Schuldnerart where
  /-- Juristische Personen, eingetragene Personengesellschaften ohne natürliche unbeschränkt haftende
      Gesellschafter und Verlassenschaften: Eröffnung auch bei Überschuldung. -/
  | mitUeberschuldungsgrund
  /-- Alle übrigen Schuldner: nur Zahlungsunfähigkeit (§ 66 Abs 1). -/
  | nurZahlungsunfaehigkeit
  deriving DecidableEq, Repr

/-- Vermögenslage für die Überschuldungsprüfung. Beträge in Cent. -/
structure Vermoegen where
  /-- Bewertete Aktiva. -/
  aktiva : Nat
  /-- Bewertete Verbindlichkeiten (Passiva). -/
  passiva : Nat
  /-- § 67 Abs 3: Betrag jener Verbindlichkeiten (auch aus Eigenkapital ersetzenden Leistungen), bei
      denen der Gläubiger einen Rangrücktritt in der dort beschriebenen Weise erklärt hat. -/
  rangruecktritt : Nat
  /-- OGH RS0064962: Die Fortbestehensprognose ist positiv (Lebensfähigkeit überwiegend wahrscheinlich
      gesichert, unter Einbeziehung geplanter Sanierungsmaßnahmen). -/
  fortbestehensprognosePositiv : Bool
  deriving DecidableEq, Repr

/-- § 67 Abs 3: Verbindlichkeiten, die bei der rechnerischen Prüfung zu berücksichtigen sind. Ein
    Rangrücktritt, der die Passiva übersteigt, wird auf die Passiva begrenzt.
    * @key p67/abs3 -/
def passivaZuBeruecksichtigen (v : Vermoegen) : Nat := v.passiva - v.rangruecktritt

/-- Rechnerische Überschuldung: die zu berücksichtigenden Passiva übersteigen die Aktiva (§ 67 Abs 3). -/
def rechnerischUeberschuldet (v : Vermoegen) : Bool :=
  decide (v.aktiva < passivaZuBeruecksichtigen v)

/-- Überschuldung im Sinn des § 67 IO nach OGH RS0064962: rechnerische Überschuldung und zugleich
    keine positive Fortbestehensprognose. -/
def ueberschuldet (v : Vermoegen) : Bool :=
  rechnerischUeberschuldet v && !v.fortbestehensprognosePositiv

/-- Befund: Überschuldung braucht die rechnerische Überschuldung und eine negative Fortbestehensprognose. -/
theorem ueberschuldet_braucht_negative_prognose (v : Vermoegen) (h : ueberschuldet v = true) :
    rechnerischUeberschuldet v = true ∧ v.fortbestehensprognosePositiv = false := by
  unfold ueberschuldet at h
  cases h1 : rechnerischUeberschuldet v <;> cases h2 : v.fortbestehensprognosePositiv <;>
    simp_all

/-- Befund (§ 67 Abs 3): Ein größerer Rangrücktritt macht die rechnerische Überschuldung nie
    wahrscheinlicher: Wer mit mehr Rangrücktritt überschuldet ist, ist es auch mit weniger. -/
theorem rangruecktritt_hilft (v : Vermoegen) (r : Nat) (h : v.rangruecktritt ≤ r)
    (hu : ueberschuldet { v with rangruecktritt := r } = true) : ueberschuldet v = true := by
  unfold ueberschuldet rechnerischUeberschuldet passivaZuBeruecksichtigen at *
  simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at *
  obtain ⟨h1, h2⟩ := hu
  exact ⟨by omega, h2⟩

/-- Beispiele: Passiva 150 000 Euro, Aktiva 100 000 Euro. Mit negativer Prognose überschuldet; mit
    positiver Prognose nicht (RS0064962); mit einem Rangrücktritt über 60 000 Euro rechnerisch nicht
    mehr überschuldet; Aktiva 150 000 Euro sind keine Überschuldung. -/
theorem beispiele_ueberschuldung :
    ueberschuldet ⟨10000000, 15000000, 0, false⟩ = true ∧
    ueberschuldet ⟨10000000, 15000000, 0, true⟩ = false ∧
    rechnerischUeberschuldet ⟨10000000, 15000000, 0, true⟩ = true ∧
    ueberschuldet ⟨10000000, 15000000, 6000000, false⟩ = false ∧
    ueberschuldet ⟨15000000, 15000000, 0, false⟩ = false := by
  decide

/-- Eröffnungsgrund. -/
inductive Grund where
  /-- § 66: Zahlungsunfähigkeit. -/
  | zahlungsunfaehigkeit
  /-- § 67: Überschuldung (nur bei Schuldnern nach § 67 Abs 1). -/
  | ueberschuldung
  /-- Kein Eröffnungsgrund erkennbar. -/
  | keiner
  deriving DecidableEq, Repr

/-- Eröffnungsgrund nach §§ 66, 67 IO: Zahlungsunfähigkeit geht vor; Überschuldung gilt nur für die
    Schuldner des § 67 Abs 1. Von § 67 Abs 2 setzt die Funktion nur um, dass Überschuldung als Grund an die
    Stelle der Zahlungsunfähigkeit tritt, nicht die übrigen sinngemäß geltenden Regeln.
    * @key p66/abs1
    * @key p67/abs1
    * @key p67/abs2 -/
def eroeffnungsgrund (s : Schuldnerart) (l : Zahlungslage) (v : Vermoegen) : Grund :=
  if zahlungsunfaehig l then .zahlungsunfaehigkeit
  else if s = .mitUeberschuldungsgrund ∧ ueberschuldet v = true then .ueberschuldung
  else .keiner

/-- Beispiele: jeder der drei Ausgänge; Überschuldung zählt bei einer natürlichen Person nicht
    und auch nicht bei positiver Fortbestehensprognose. -/
theorem beispiele_eroeffnungsgrund :
    eroeffnungsgrund .mitUeberschuldungsgrund ⟨true, false, false, false⟩ ⟨0, 0, 0, true⟩
      = .zahlungsunfaehigkeit ∧
    eroeffnungsgrund .mitUeberschuldungsgrund ⟨false, false, false, false⟩
      ⟨10000000, 15000000, 0, false⟩ = .ueberschuldung ∧
    eroeffnungsgrund .nurZahlungsunfaehigkeit ⟨false, false, false, false⟩
      ⟨10000000, 15000000, 0, false⟩ = .keiner ∧
    eroeffnungsgrund .mitUeberschuldungsgrund ⟨false, false, true, true⟩
      ⟨15000000, 10000000, 0, true⟩ = .keiner ∧
    eroeffnungsgrund .mitUeberschuldungsgrund ⟨false, false, false, false⟩
      ⟨10000000, 15000000, 0, true⟩ = .keiner := by
  decide

/-! ## Antragspflicht und Frist (§ 69) -/

/-- § 69 Abs 2 und 2a: Höchstfrist in Tagen für den Antrag. Sechzig Tage, bei einer durch eine
    Naturkatastrophe eingetretenen Zahlungsunfähigkeit 120 Tage.
    * @key p69/abs2/satz1
    * @key p69/abs2a -/
def hoechstfristTage (katastrophe : Bool) : Nat := if katastrophe then 120 else 60

/-- Ein Antrag auf Eröffnung des Insolvenzverfahrens. Tage zählen ab einem Bezugstag. -/
structure Antrag where
  /-- Tag, an dem der Eröffnungsgrund eingetreten ist (§ 69 Abs 2: „Eintritt der Zahlungsunfähigkeit“). -/
  eintrittTag : Nat
  /-- Tag der Antragstellung. -/
  antragTag : Nat
  /-- § 69 Abs 2a: Die Zahlungsunfähigkeit ist durch eine Naturkatastrophe eingetreten. -/
  katastrophe : Bool
  /-- Der Antrag wurde schuldhaft zögerlich gestellt (Tatsachen- und Verschuldensfrage, Parameter). -/
  zoegerlichSchuldhaft : Bool
  /-- § 69 Abs 2 Satz 2: Die Eröffnung eines Sanierungsverfahrens mit Eigenverwaltung wurde sorgfältig
      betrieben. -/
  sanierungSorgfaeltigBetrieben : Bool
  deriving DecidableEq, Repr

/-- § 69 Abs 2 Satz 2: Schuldhaft verzögert ist der Antrag nicht, wenn die Eröffnung eines
    Sanierungsverfahrens mit Eigenverwaltung sorgfältig betrieben worden ist.
    * @key p69/abs2/satz2 -/
def schuldhaftVerzoegert (a : Antrag) : Bool :=
  a.zoegerlichSchuldhaft && !a.sanierungSorgfaeltigBetrieben

/-- § 69 Abs 2: Der Antrag ist rechtzeitig, wenn er nicht schuldhaft verzögert und spätestens am
    letzten Tag der Höchstfrist (60 bzw. 120 Tage nach dem Eintritt) gestellt wurde.
    * @key p69/abs2/satz1 -/
def rechtzeitig (a : Antrag) : Bool :=
  !schuldhaftVerzoegert a && decide (a.antragTag ≤ a.eintrittTag + hoechstfristTage a.katastrophe)

/-- Befund (§ 69 Abs 2): Der 60. Tag ist noch rechtzeitig, der 61. nicht mehr; schuldhaftes Zögern
    verdirbt auch einen Antrag am ersten Tag. -/
theorem frist_sechzig_tage :
    rechtzeitig ⟨0, 60, false, false, false⟩ = true ∧
    rechtzeitig ⟨0, 61, false, false, false⟩ = false ∧
    rechtzeitig ⟨10, 70, false, false, false⟩ = true ∧
    rechtzeitig ⟨10, 71, false, false, false⟩ = false ∧
    rechtzeitig ⟨0, 1, false, true, false⟩ = false := by
  decide

/-- Befund (§ 69 Abs 2a): Bei einer Naturkatastrophe verlängert sich die Frist auf 120 Tage; was ohne
    Katastrophe rechtzeitig war, ist es auch mit Katastrophe. -/
theorem katastrophe_verlaengert (a : Antrag) (h : rechtzeitig { a with katastrophe := false } = true) :
    rechtzeitig { a with katastrophe := true } = true := by
  simp only [rechtzeitig, schuldhaftVerzoegert, hoechstfristTage, Bool.and_eq_true,
    Bool.not_eq_true', decide_eq_true_eq, Bool.false_eq_true, ite_false, ite_true] at h ⊢
  obtain ⟨h1, h2⟩ := h
  exact ⟨h1, by omega⟩

/-- Beispiel zu `katastrophe_verlaengert`: Am 90. Tag ist ein Antrag nach einem Hochwasser noch
    rechtzeitig, ohne Naturkatastrophe nicht. -/
theorem hochwasser_90_tage :
    rechtzeitig ⟨0, 90, true, false, false⟩ = true ∧
    rechtzeitig ⟨0, 90, false, false, false⟩ = false ∧
    rechtzeitig ⟨0, 120, true, false, false⟩ = true ∧
    rechtzeitig ⟨0, 121, true, false, false⟩ = false := by
  decide

/-- Befund (§ 69 Abs 2 Satz 2, nach dem Wortlaut): Ein sorgfältig betriebenes Sanierungsverfahren
    verhindert das „schuldhafte Zögern“, verlängert die Grenze von sechzig Tagen aber nicht. -/
theorem sanierung_verlaengert_frist_nicht :
    rechtzeitig ⟨0, 30, false, true, true⟩ = true ∧
    rechtzeitig ⟨0, 61, false, true, true⟩ = false ∧
    rechtzeitig ⟨0, 30, false, true, false⟩ = false := by
  decide

/-- Hilfssatz: Das sorgfältige Betreiben eines Sanierungsverfahrens macht einen Antrag nie
    verspäteter, es kann ihn nur retten. -/
theorem sanierung_schadet_nie (a : Antrag) (h : rechtzeitig a = true) :
    rechtzeitig { a with sanierungSorgfaeltigBetrieben := true } = true := by
  unfold rechtzeitig schuldhaftVerzoegert at *
  simp_all

/-- § 69 Abs 3a Satz 1: Hat eine Kapitalgesellschaft keine organschaftlichen Vertreter, trifft die
    Antragspflicht den Gesellschafter mit einem Anteil von mehr als der Hälfte am Stammkapital
    (Anteil in Promille).
    * @key p69/abs3a -/
def antragspflichtigerGesellschafter (hatOrganschaftlicheVertreter : Bool) (anteilPromille : Nat) :
    Bool :=
  !hatOrganschaftlicheVertreter && decide (500 < anteilPromille)

/-- Beispiele: Genau die Hälfte ist nicht „mehr als die Hälfte“; mit Geschäftsführerin trifft die Pflicht
    nicht den Gesellschafter nach Abs 3a. -/
theorem beispiele_abs3a :
    antragspflichtigerGesellschafter false 501 = true ∧
    antragspflichtigerGesellschafter false 500 = false ∧
    antragspflichtigerGesellschafter true 900 = false := by
  decide

/-- § 69 Abs 5: Schadenersatzansprüche wegen Quotenverschlechterung können die Insolvenzgläubiger erst
    nach Rechtskraft der Aufhebung des Insolvenzverfahrens geltend machen.
    * @key p69/abs5 -/
def quotenschadenGeltendmachbar (aufhebungRechtskraeftigAm : Option Grundlagen.Datum) (tag : Grundlagen.Datum) : Bool :=
  match aufhebungRechtskraeftigAm with
  | none => false
  | some r => Grundlagen.Datum.le r tag

/-- Beispiele zu § 69 Abs 5: Rechtskraft am 15. März 2027; davor und im laufenden Verfahren nein, ab dann ja. -/
theorem beispiele_abs5 :
    quotenschadenGeltendmachbar none ⟨2027, 3, 15⟩ = false ∧ quotenschadenGeltendmachbar (some ⟨2027, 3, 15⟩) ⟨2027, 3, 14⟩ = false ∧ quotenschadenGeltendmachbar (some ⟨2027, 3, 15⟩) ⟨2027, 3, 15⟩ = true := by
  decide

end AustrianLawLean.IO.Insolvenzgruende
