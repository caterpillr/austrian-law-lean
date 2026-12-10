import AustrianLawLean.Grundlagen.Wertung

/-!
# Liefervertrag: Preisänderung, Kündigung, Wechsel, Ratenzahlung (§§ 21, 24, 25, 26, 28 ElWG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Elektrizitätswirtschaftsgesetz
(ElWG, BGBl. I Nr. 91/2025, löst das ElWOG 2010 ab): § 6 (`NOR40273921`), § 21 (`NOR40273936`),
§ 24 (`NOR40273939`), § 25 (`NOR40273940`), § 26 (`NOR40274115`), § 28 (`NOR40273943`). Alle
genannten Bestimmungen gelten am 4. Dezember 2026; für sie ist im RIS keine künftige Fassung
kundgemacht.

Zitate:
* **§ 6 Abs 1 Z 63 ElWG:** „„Haushaltskunden“ Verbraucher im Sinne des § 1 Abs. 1 Z 2 des
  Konsumentenschutzgesetzes (KSchG), BGBl. Nr. 140/1979, die Strom für den Eigenverbrauch im
  Haushalt kaufen;“
* **§ 6 Abs 1 Z 80 ElWG:** „„Kleinunternehmen“ ein Unternehmen im Sinne des § 1 Abs. 1 Z 1 KSchG, das
  weniger als fünfzig Personen beschäftigt, weniger als 100 000 kWh pro Jahr an Elektrizität
  verbraucht und einen Jahresumsatz oder eine Jahresbilanzsumme von höchstens zehn Millionen Euro
  hat;“
* **§ 21 Abs 2 Satz 1 ElWG:** „Änderungen der Allgemeinen Lieferbedingungen und der vertraglich
  vereinbarten Entgelte sind den Endkundinnen und Endkunden mindestens einen Monat vor Wirksamkeit
  der Änderungen schriftlich im Wege der gemäß § 18 vereinbarten Kommunikation mitzuteilen.“
* **§ 21 Abs 2 (Hinweis auf das Widerspruchsrecht):** „Gleichzeitig sind die Endkundinnen und
  Endkunden darauf hinzuweisen, dass sie berechtigt sind, den Änderungen binnen vier Wochen ab
  Zustellung der Mitteilung kostenlos und ungeachtet allfälliger vertraglicher Bindungen zu
  widersprechen.“
* **§ 21 Abs 3 ElWG:** „Eine Entgeltänderung nach Abs. 1 erster Satz ist bei Haushaltskundinnen und
  Haushaltskunden sowie Kleinunternehmen nur bei unbefristeten Verträgen zulässig.“ Weiter: „Eine
  Entgelterhöhung kann frühestens sechs Monate nach Lieferbeginn bzw. nach Wirksamkeit der
  vorangegangenen Entgeltänderung wirksam werden.“
* **§ 21 Abs 5 ElWG:** „Enthält die Mitteilung über die Änderung der vertraglich vereinbarten Entgelte
  gemäß Abs. 2 keine Information über Anlass, Voraussetzungen, Umfang oder erstmalige Wirksamkeit ist
  die Entgeltänderung unwirksam. Sollte eine Entgeltänderung im Verhältnis zum genannten Anlass im
  Sinne des Abs. 3 unangemessen sein, tritt an deren Stelle eine angemessene Entgeltänderung.“
* **§ 21 Abs 6 ElWG:** „Ändern sich während eines laufenden Liefervertrages durch hoheitliche
  Anordnungen Steuern und Abgaben, die unmittelbar auf die Lieferung elektrischer Energie erhoben
  werden, können diese Änderungen an Endkundinnen und Endkunden weitergegeben werden. In diesem Fall
  bedarf es keiner Mitteilung nach Abs. 2 und es entsteht kein Widerspruchsrecht.“
* **§ 24 ElWG:** „Haushaltskundinnen und Haushaltskunden sowie Kleinunternehmen können Verträge mit
  ihrem Lieferanten, Abnehmern oder Aggregatoren unter Einhaltung einer Frist von zwei Wochen
  kündigen, ohne einen gesonderten Kündigungstermin einhalten zu müssen. Kürzere Fristen für die
  Kündigung seitens Haushaltskundinnen und Haushaltskunden sowie Kleinunternehmen können vertraglich
  vereinbart werden. Lieferanten, Abnehmer und Aggregatoren können Verträge mit Haushaltskundinnen
  und Haushaltskunden sowie Kleinunternehmen nur unter Einhaltung einer Frist von zumindest acht
  Wochen kündigen. Sind Bindungsfristen vertraglich vereinbart, so ist die ordentliche Kündigung
  spätestens zum Ende des ersten Vertragsjahres bzw. zum Ende der allfällig kürzeren Bindungsfrist und
  danach für Haushaltskundinnen und Haushaltskunden sowie Kleinunternehmen unter Einhaltung einer
  Frist von zwei Wochen möglich.“ (Rest: Kündigung durch den Lieferanten nach Ablauf der
  Bindungsfrist, wieder acht Wochen.)
* **§ 25 Abs 1 Satz 1 ElWG:** „Kundinnen und Kunden haben das Recht, den Lieferanten ihres Liefer- oder
  Abnahmevertrags sowie den Aggregator zu wechseln.“
* **§ 25 Abs 2 ElWG:** „Der Wechsel des Lieferanten oder Aggregators darf, unbeschadet weiterer
  bestehender zivilrechtlicher Verpflichtungen, höchstens drei Wochen, gerechnet ab Kenntnisnahme des
  Wechsels durch den Netzbetreiber, in Anspruch nehmen. Ab 1. April 2026 darf der technische Vorgang
  des Wechsels des Lieferanten oder Aggregators 24 Stunden nicht überschreiten und muss an jedem
  Arbeitstag möglich sein.“
* **§ 25 Abs 3 ElWG:** „Der Wechsel des Lieferanten oder Aggregators ist für Endkundinnen und
  Endkunden sowie Einspeiser mit keinen gesonderten Kosten verbunden.“
* **§ 25 Abs 5 Satz 2 ElWG:** „Die Information hat auf die Möglichkeit eines Wechsels sowie das
  Vergleichsinstrument der Regulierungsbehörde gemäß § 27 hinzuweisen und zumindest vier Wochen vor
  Ende der Bindungsfrist zu erfolgen.“
* **§ 26 Abs 1 Satz 2 ElWG:** „Der adressierte Lieferant oder Aggregator hat binnen fünf Arbeitstagen
  die Anfrage auf Vertragsabschluss schriftlich anzunehmen oder abzulehnen.“
* **§ 28 Abs 1 ElWG:** „Netzbetreiber und Lieferanten haben Haushaltskundinnen und Haushaltskunden
  sowie Kleinunternehmen für den Fall einer aus einer Rechnung resultierenden Nachzahlung die
  Möglichkeit einer Ratenzahlung für die Laufzeit von bis zu 12 Monaten einzuräumen. In begründeten
  Fällen ist eine Laufzeit von bis zu 18 Monaten einzuräumen. Abweichend davon ist für eine aus einer
  Monatsrechnung resultierenden Nachzahlung die Ratenzahlung einmal im Jahr mit einer Laufzeit von
  bis zu sechs Monaten möglich.“
* **§ 28 Abs 2 Satz 1 ElWG:** „Durch die Geltendmachung des Rechts nach Abs. 1 wird die Fälligkeit der
  Nachzahlung aus der Rechnung für Haushaltskundinnen und Haushaltskunden aufgehoben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ElWG §21"` und `"ElWG §34"` (Justiz), `"ElWG §34"` (Vwgh) und
`"ElWOG 2010 §80"` (Justiz): jeweils keine Treffer. Das ElWG gilt erst seit 24. Dezember 2025
(Teile seit 1. April und 1. Oktober 2026); Rechtsprechung dazu gibt es noch nicht. Zur Preisänderung
nach dem ElWOG 2010 und dem EAG (Preisänderungsklauseln) gibt es Rechtsprechung des OGH, die hier
nicht ausgewertet ist.

## Befunde

* **Mehrere Mängel zugleich (`maengel`):** Die Preisänderung hat fünf unabhängige Hürden (unbefristeter
  Vertrag, vollständige Mitteilung, ein Monat Vorlauf, sechs Monate Sperre, Angemessenheit); drei davon
  (befristeter Vertrag, Sperre, Angemessenheit) gelten nach dem Wortlaut nur für Haushaltskunden und
  Kleinunternehmen, die beiden anderen für alle Endkunden. `maengel`
  liefert alle verletzten Hürden; die Liste ist genau dann leer, wenn alle erfüllt sind
  (`maengel_leer_gdw`). Eine Weitergabe geänderter Steuern und Abgaben (Abs 6) ist nie mangelhaft
  (`steuer_ohne_mangel`).
* **Sechs-Monats-Sperre (`erhoehung_zu_frueh`):** Bei Haushaltskunden und Kleinunternehmen ist eine
  Erhöhung vor Ablauf von sechs Monaten seit Lieferbeginn oder der letzten Preisänderung immer ein
  Mangel (außer bei Steuern und Abgaben).
* **Bindungsfrist nie länger als ein Jahr (`bindung_hoechstens_ein_jahr`):** Der früheste
  Kündigungstermin des Kunden liegt nie später als zwölf Monate nach Vertragsbeginn („spätestens zum
  Ende des ersten Vertragsjahres“); danach genügen zwei Wochen Kündigungsfrist. Der Lieferant braucht mindestens viermal so lange wie der Kunde: acht statt zwei Wochen
  (`lieferant_laenger_als_kunde`).
* **Ratenzahlung (`raten_monatsrechnung_hoechstens_sechs`):** Eine Monatsrechnung gibt höchstens sechs
  Monate Raten und nur einmal im Jahr, eine Jahresrechnung 12, begründet 18 Monate.

**Annahmen:** (1) Monate sind ganze Monate, die Frist „mindestens einen Monat vor Wirksamkeit“ heißt im Modell
mindestens ein voller Monat; die Fristberechnung nach Tagen ist nicht modelliert. Die Sechs-Monats-Frist
wird bis zur Wirksamkeit der Erhöhung gezählt (Abs 3: „frühestens sechs Monate nach Lieferbeginn bzw. nach
Wirksamkeit der vorangegangenen Entgeltänderung wirksam werden“). (2) Die Sperre von
sechs Monaten (§ 21 Abs 3) und der Maßstab der Angemessenheit (Satz 2) werden nur für Haushaltskunden und
Kleinunternehmen angewandt; der Wortlaut des Sperr-Satzes nennt keine Kundengruppe, Satz 1 und 2 des
Abs 3 sprechen aber nur von diesen. Für andere Endkunden ist die Sperre damit „nicht modelliert“, nicht
„nicht vorhanden“. (3) Die
Änderung erfolgt nach dem gesetzlichen Änderungsrecht des Abs 1 Satz 1; vertraglich vereinbarte
Preisgleitklauseln sind nicht erfasst (Abs 1 Satz 2, Abs 7).

## Nicht modelliert

* Ob eine Änderung „angemessen“ ist (Abs 3: Anlass, Deckungsbeitrag) ist eine Wertung und ein Parameter, seit AP 177 vom Typ
  `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) ohne Voreinstellung (früher `Bool := true`). Bei `offen` meldet
  `maengel` keinen Mangel `unangemessen`; das ehrliche Ergebnis liefert `zulaessigWertung` (`offen`, wenn nur die Wertung fehlt). Ebenso die
  Entgeltsenkung nach Wegfall des Anlasses (Abs 3, spätestens sechs Monate), die Berichtspflicht des
  Abs 8 und die Folgen des Widerspruchs im Einzelnen (Vertragsende zum Monatsletzten nach drei
  Monaten, Abs 4).
* Die Kündigungsfrist des Lieferanten ist als Untergrenze (acht Wochen) modelliert; ob Bindungsfristen
  auch den Lieferanten binden, regelt § 24 nicht ausdrücklich.
* Dynamische Preise (§ 22), Aggregierungsverträge (§ 23), Wechselplattform und Verordnungen der
  Regulierungsbehörde (§ 26 Abs 3 bis 6), Vergleichsinstrument (§ 27), Verordnung zur Ratenzahlung
  (§ 28 Abs 3), Kündigungstermin bei Kündigung durch den Kunden im Einzelnen.
* Ob jemand Verbraucher oder Unternehmer nach dem KSchG ist (Parameter).
* Die Aufhebung der Fälligkeit der Nachzahlung durch die Geltendmachung des Ratenzahlungsrechts
  (§ 28 Abs 2 Satz 1, nur Haushaltskunden), das Recht des Haushaltskunden, die Dauer der Raten innerhalb
  der zulässigen Laufzeit selbst zu bestimmen (§ 28 Abs 1 Satz 4), und die vorzeitige Rückzahlung (Abs 2
  Satz 2).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ElWG.Lieferung

open Grundlagen.Wertung (Wertung)

/-! ## Kundenkreis -/

/-- Ein Unternehmen, soweit es für die Eigenschaft als Kleinunternehmen darauf ankommt
    (§ 6 Abs 1 Z 80 ElWG). `umsatzCent`: Jahresumsatz oder Jahresbilanzsumme in Cent. -/
structure Unternehmen where
  /-- Unternehmen im Sinne des § 1 Abs 1 Z 1 KSchG (Parameter). -/
  kschgUnternehmer : Bool
  /-- Zahl der beschäftigten Personen. -/
  beschaeftigte : Nat
  /-- Stromverbrauch in kWh pro Jahr. -/
  kwhProJahr : Nat
  /-- Jahresumsatz oder Jahresbilanzsumme in Cent. -/
  umsatzCent : Nat
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Z 80 ElWG: weniger als 50 Personen, weniger als 100 000 kWh pro Jahr, Umsatz oder
    Bilanzsumme höchstens zehn Millionen Euro (1 000 000 000 Cent). -/
def istKleinunternehmen (u : Unternehmen) : Bool :=
  u.kschgUnternehmer && decide (u.beschaeftigte < 50) && decide (u.kwhProJahr < 100000) &&
    decide (u.umsatzCent ≤ 1000000000)

/-! ## Preisänderung (§ 21) -/

/-- Mangel einer Preisänderung durch den Lieferanten. -/
inductive Mangel where
  /-- § 21 Abs 3 Satz 1: nur bei unbefristeten Verträgen zulässig. -/
  | befristeterVertrag
  /-- § 21 Abs 5 Satz 1: Mitteilung ohne Anlass, Voraussetzungen, Umfang oder erstmalige Wirksamkeit,
      die Änderung ist unwirksam. -/
  | mitteilungUnvollstaendig
  /-- § 21 Abs 2 Satz 1: weniger als ein Monat zwischen Mitteilung und Wirksamkeit. -/
  | mitteilungZuSpaet
  /-- § 21 Abs 3: Erhöhung früher als sechs Monate nach Lieferbeginn oder letzter Änderung. -/
  | erhoehungZuFrueh
  /-- § 21 Abs 3 Satz 2 und Abs 5 Satz 2: unangemessen, an die Stelle tritt eine angemessene Änderung.
      Der Maßstab des Abs 3 Satz 2 gilt nach seinem Wortlaut nur für Haushaltskunden und
      Kleinunternehmen. -/
  | unangemessen
  deriving DecidableEq, Repr

/-- Eine Entgelterhöhung nach § 21 Abs 1 Satz 1 ElWG. -/
structure Preisaenderung where
  /-- Haushaltskunde (§ 6 Abs 1 Z 63) oder Kleinunternehmen (Z 80). -/
  geschuetzt : Bool
  /-- Der Liefervertrag ist unbefristet. -/
  unbefristet : Bool
  /-- § 21 Abs 6: Weitergabe geänderter Steuern oder Abgaben, die unmittelbar auf die Lieferung
      elektrischer Energie erhoben werden. -/
  steuerAbgabe : Bool := false
  /-- Die Mitteilung nennt Anlass, Voraussetzungen, Umfang und erstmalige Wirksamkeit (Abs 5). -/
  mitteilungVollstaendig : Bool
  /-- Volle Monate zwischen Mitteilung und Wirksamkeit (Abs 2 Satz 1). -/
  monateVorWirksamkeit : Nat
  /-- Volle Monate zwischen Lieferbeginn bzw. Wirksamkeit der vorangegangenen Änderung und der
      Wirksamkeit dieser Erhöhung (Abs 3). -/
  monateSeitLetzterAenderung : Nat
  /-- Die Änderung steht in angemessenem Verhältnis zum Anlass (Abs 3 Satz 2; Wertung als Parameter ohne Voreinstellung, nur für
      geschützte Kunden von Belang). `offen`: nicht entschieden. -/
  angemessen : Wertung
  deriving DecidableEq, Repr

/-- Alle verletzten Hürden einer Preiserhöhung nach § 21 ElWG, in der Reihenfolge des Gesetzes.
    Die Weitergabe von Steuern und Abgaben (Abs 6) braucht weder Mitteilung noch Wartefrist. Der Mangel `unangemessen` wird nur
    gemeldet, wenn die Wertung `angemessen` mit `nein` entschieden ist; bei `offen` fehlt er, ohne dass die Änderung damit als
    angemessen geprüft wäre (siehe `zulaessigWertung`). -/
def maengel (p : Preisaenderung) : List Mangel :=
  if p.steuerAbgabe then []
  else
    (if p.geschuetzt && !p.unbefristet then [Mangel.befristeterVertrag] else []) ++
    (if !p.mitteilungVollstaendig then [Mangel.mitteilungUnvollstaendig] else []) ++
    (if p.monateVorWirksamkeit < 1 then [Mangel.mitteilungZuSpaet] else []) ++
    (if p.geschuetzt && p.monateSeitLetzterAenderung < 6 then [Mangel.erhoehungZuFrueh] else []) ++
    (if p.geschuetzt && decide (p.angemessen = .nein) then [Mangel.unangemessen] else [])

/-- § 21 Abs 6: Die Weitergabe geänderter Steuern und Abgaben ist nie mangelhaft. -/
theorem steuer_ohne_mangel (p : Preisaenderung) (h : p.steuerAbgabe = true) : maengel p = [] := by
  simp [maengel, h]

/-- § 21 Abs 3: Bei Haushaltskunden und Kleinunternehmen ist eine Erhöhung vor Ablauf von sechs
    Monaten (seit Lieferbeginn oder letzter Änderung) immer mangelhaft, außer bei Steuern und
    Abgaben. -/
theorem erhoehung_zu_frueh (p : Preisaenderung) (hg : p.geschuetzt = true)
    (hs : p.steuerAbgabe = false) (h : p.monateSeitLetzterAenderung < 6) :
    Mangel.erhoehungZuFrueh ∈ maengel p := by
  simp [maengel, hg, hs, h]

/-- Die Liste ist genau dann leer, wenn alle Hürden des § 21 erfüllt sind (oder Abs 6 gilt). -/
theorem maengel_leer_gdw (p : Preisaenderung) :
    maengel p = [] ↔
      p.steuerAbgabe = true ∨
        ((p.geschuetzt = true → p.unbefristet = true) ∧ p.mitteilungVollstaendig = true ∧
          1 ≤ p.monateVorWirksamkeit ∧
          (p.geschuetzt = true → 6 ≤ p.monateSeitLetzterAenderung) ∧
          (p.geschuetzt = true → p.angemessen ≠ .nein)) := by
  cases h1 : p.steuerAbgabe <;> cases h2 : p.geschuetzt <;> cases h3 : p.unbefristet <;>
    cases h4 : p.mitteilungVollstaendig <;> cases h5 : p.angemessen <;>
    simp [maengel, h1, h2, h3, h4, h5] <;> omega

/-- Die Hürden des § 21 ohne den Maßstab der Angemessenheit (die vier festen Hürden); bei Steuern und Abgaben (Abs 6) leer. -/
def maengelOhneAngemessenheit (p : Preisaenderung) : List Mangel :=
  if p.steuerAbgabe then []
  else
    (if p.geschuetzt && !p.unbefristet then [Mangel.befristeterVertrag] else []) ++
    (if !p.mitteilungVollstaendig then [Mangel.mitteilungUnvollstaendig] else []) ++
    (if p.monateVorWirksamkeit < 1 then [Mangel.mitteilungZuSpaet] else []) ++
    (if p.geschuetzt && p.monateSeitLetzterAenderung < 6 then [Mangel.erhoehungZuFrueh] else [])

/-- Die Angemessenheit, soweit sie für das Ergebnis zählt: die Wertung für geschützte Kunden, sonst und bei Steuern und Abgaben `ja`
    (kein Maßstab, nichts zu werten). -/
def angemessenheit (p : Preisaenderung) : Wertung :=
  if p.geschuetzt && !p.steuerAbgabe then p.angemessen else .ja

/-- **Ehrliches Ergebnis (AP 177):** Die Preiserhöhung ist mängelfrei (`ja`), hat einen Mangel (`nein`) oder ist bei den festen Hürden
    mängelfrei, aber die Angemessenheit ist nicht entschieden (`offen`). Kleene-„und“ der vier festen Hürden und der Angemessenheit. -/
def zulaessigWertung (p : Preisaenderung) : Wertung :=
  Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool (maengelOhneAngemessenheit p).isEmpty) (angemessenheit p)

/-- **Satz (bestimmt bleibt bestimmt):** Ist die Preiserhöhung schon bei offener Angemessenheit als mangelhaft erkannt (`nein`), so
    bleibt es bei jeder Entscheidung der Wertung dabei; ist sie `ja` (bei ungeschützten Kunden und bei Steuern und Abgaben, wo die
    Angemessenheit nicht zählt), ebenso. Folgt aus `Grundlagen.Wertung.Wertung.und_mono` und
    `gleich_wenn_bestimmt`. -/
theorem zulaessigWertung_bleibt (p : Preisaenderung) (w : Wertung) (h : p.angemessen = .offen)
    (hb : zulaessigWertung p ≠ .offen) : zulaessigWertung { p with angemessen := w } = zulaessigWertung p := by
  have hm : Grundlagen.Wertung.Wertung.Verfeinert (zulaessigWertung p) (zulaessigWertung { p with angemessen := w }) := by
    unfold zulaessigWertung
    apply Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
    unfold angemessenheit
    simp only [h]
    split
    · exact Grundlagen.Wertung.Wertung.offen_verfeinert _
    · exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  exact (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hm hb).symm

/-- Widerspruchsfrist des Kunden in Tagen: vier Wochen ab Zustellung der Mitteilung
    (§ 21 Abs 2). -/
def widerspruchsfristTage : Nat := 28

/-- Der Widerspruch ist rechtzeitig, wenn er höchstens 28 Tage nach Zustellung erklärt wird. -/
def widerspruchRechtzeitig (tageSeitZustellung : Nat) : Bool :=
  decide (tageSeitZustellung ≤ widerspruchsfristTage)

/-! ## Kündigung (§ 24) -/

/-- Kündigungsfrist des Kunden (Haushaltskunde, Kleinunternehmen) in Wochen: zwei, ohne
    Kündigungstermin (§ 24 Satz 1; kürzere Fristen vertraglich möglich, Satz 2). -/
def fristKundeWochen : Nat := 2

/-- Kündigungsfrist des Lieferanten gegenüber Haushaltskunden und Kleinunternehmen in Wochen:
    zumindest acht (§ 24 Satz 3). -/
def fristLieferantWochen : Nat := 8

/-- § 24 Satz 4: Früheste ordentliche Kündigung des Kunden in Monaten seit Vertragsbeginn. Ohne
    Bindungsfrist jederzeit (0), mit Bindungsfrist `b` zum Ende des ersten Vertragsjahres bzw. zum Ende
    der kürzeren Bindungsfrist, also nach `min b 12` Monaten; danach gilt wieder die Frist von zwei
    Wochen. -/
def fruehesteKuendigungMonate (bindungMonate : Option Nat) : Nat :=
  match bindungMonate with
  | none => 0
  | some b => min b 12

/-- § 24 Satz 4: Eine vereinbarte Bindung hält den Kunden nie länger als ein Jahr (und nie länger,
    als sie vereinbart ist). -/
theorem bindung_hoechstens_ein_jahr (b : Option Nat) :
    fruehesteKuendigungMonate b ≤ 12 ∧ ∀ n, b = some n → fruehesteKuendigungMonate b ≤ n := by
  cases b with
  | none => simp [fruehesteKuendigungMonate]
  | some n => simp [fruehesteKuendigungMonate]; omega

/-- § 24: Der Lieferant braucht mindestens viermal so lange wie der Kunde (acht statt zwei Wochen). -/
theorem lieferant_laenger_als_kunde : 4 * fristKundeWochen ≤ fristLieferantWochen := by decide

/-! ## Wechsel des Lieferanten (§§ 25, 26) -/

/-- § 25 Abs 2 Satz 1: Der Wechsel darf höchstens drei Wochen (21 Tage) ab Kenntnisnahme des Wechsels
    durch den Netzbetreiber in Anspruch nehmen. -/
def wechselDauerOk (tageSeitKenntnis : Nat) : Bool := decide (tageSeitKenntnis ≤ 21)

/-- § 25 Abs 2 Satz 2: Seit 1. April 2026 darf der technische Vorgang höchstens 24 Stunden dauern. -/
def technischerWechselOk (stunden : Nat) : Bool := decide (stunden ≤ 24)

/-- § 25 Abs 5 Satz 2: Die Information über das Ende der Bindungsfrist erfolgt zumindest vier Wochen
    (28 Tage) davor. -/
def infoVorBindungsendeOk (tageVorEnde : Nat) : Bool := decide (28 ≤ tageVorEnde)

/-- § 26 Abs 1 Satz 2: Der angefragte Lieferant nimmt die Anfrage auf Vertragsabschluss binnen fünf
    Arbeitstagen an oder lehnt sie ab. -/
def antwortRechtzeitig (arbeitstage : Nat) : Bool := decide (arbeitstage ≤ 5)

/-! ## Ratenzahlung (§ 28) -/

/-- Art der Rechnung, aus der die Nachzahlung folgt. -/
inductive Rechnung where
  /-- Jahres- oder sonstige Rechnung. -/
  | jahr
  /-- Monatsrechnung. -/
  | monat
  deriving DecidableEq, Repr

/-- § 28 Abs 1: Höchste Laufzeit der Ratenzahlung in Monaten für Haushaltskunden und
    Kleinunternehmen (`none`: kein Anspruch). Jahresrechnung: 12, in begründeten Fällen 18 Monate.
    Monatsrechnung: einmal im Jahr bis zu sechs Monate; wurde das Recht in diesem Jahr schon in
    Anspruch genommen, besteht kein Anspruch. -/
def ratenMonate (geschuetzt : Bool) (art : Rechnung) (begruendet schonImJahrGenutzt : Bool) :
    Option Nat :=
  if !geschuetzt then none
  else match art with
    | .jahr => if begruendet then some 18 else some 12
    | .monat => if schonImJahrGenutzt then none else some 6

/-- § 28 Abs 1 Satz 3: Bei einer Monatsrechnung gibt es nie mehr als sechs Monate Raten, und nie
    mehr als bei einer Jahresrechnung ohne Begründung. -/
theorem raten_monatsrechnung_hoechstens_sechs (g b s : Bool) (n : Nat)
    (h : ratenMonate g .monat b s = some n) : n ≤ 6 := by
  unfold ratenMonate at h
  cases g <;> cases s <;> simp at h <;> omega

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Ein Haushaltskunde, unbefristet, vollständige Mitteilung zwei Monate vorher, seit einem Jahr kein
    Preiswechsel, angemessen: kein Mangel. -/
def sauber : Preisaenderung :=
  { geschuetzt := true, unbefristet := true, mitteilungVollstaendig := true,
    monateVorWirksamkeit := 2, monateSeitLetzterAenderung := 12, angemessen := .ja }

example : maengel sauber = [] := by decide

/-- Alle fünf Hürden verletzt: befristeter Vertrag, unvollständige und zu späte Mitteilung, drei
    Monate seit Lieferbeginn, unangemessen. -/
example : maengel
      { sauber with
        unbefristet := false
        mitteilungVollstaendig := false
        monateVorWirksamkeit := 0
        monateSeitLetzterAenderung := 3
        angemessen := .nein } =
    [.befristeterVertrag, .mitteilungUnvollstaendig, .mitteilungZuSpaet, .erhoehungZuFrueh,
     .unangemessen] := by decide

/-- **Beispiel (offene Wertung, AP 177):** Dieselbe saubere Erhöhung, aber die Angemessenheit ist nicht entschieden: `maengel` meldet
    nichts, das ehrliche Ergebnis `zulaessigWertung` ist `offen`. Entschieden mit `ja` wird es `ja`, mit `nein` kommt der Mangel
    `unangemessen` und das Ergebnis `nein`. -/
example :
    maengel { sauber with angemessen := .offen } = [] ∧ zulaessigWertung { sauber with angemessen := .offen } = .offen ∧
    zulaessigWertung { sauber with angemessen := .ja } = .ja ∧
    maengel { sauber with angemessen := .nein } = [.unangemessen] ∧
    zulaessigWertung { sauber with angemessen := .nein } = .nein := by decide

/-- **Beispiel (was bei offener Wertung feststeht, AP 177):** Ist die Mitteilung unvollständig (Abs 5, Mangel unabhängig von der
    Angemessenheit) und die Angemessenheit offen, ist das Ergebnis schon `nein`, und es bleibt bei jeder Entscheidung `nein`
    (`zulaessigWertung_bleibt`). Die Annahmen des Satzes sind erfüllt. -/
example :
    zulaessigWertung { sauber with mitteilungVollstaendig := false, angemessen := .offen } = .nein ∧
    zulaessigWertung { sauber with mitteilungVollstaendig := false, angemessen := .ja } = .nein ∧
    zulaessigWertung { sauber with mitteilungVollstaendig := false, angemessen := .nein } = .nein := by decide

example : zulaessigWertung { sauber with mitteilungVollstaendig := false, angemessen := .ja } =
    zulaessigWertung { sauber with mitteilungVollstaendig := false, angemessen := .offen } :=
  zulaessigWertung_bleibt { sauber with mitteilungVollstaendig := false, angemessen := .offen } .ja rfl (by decide)

/-- **Beispiel (`ja`-Zweig von `zulaessigWertung_bleibt`, AP 177):** Bei einem Kunden, der nicht Haushaltskunde oder
    Kleinunternehmen ist (`geschuetzt = false`), zählt die Angemessenheit im Modell nicht (`angemessenheit`); die saubere Erhöhung ist
    `ja`, gleich wie die Wertung ausfällt. -/
example : zulaessigWertung { sauber with geschuetzt := false, angemessen := .offen } = .ja ∧
    zulaessigWertung { sauber with geschuetzt := false, angemessen := .nein } = .ja := by decide

example : zulaessigWertung { sauber with geschuetzt := false, angemessen := .nein } =
    zulaessigWertung { sauber with geschuetzt := false, angemessen := .offen } :=
  zulaessigWertung_bleibt { sauber with geschuetzt := false, angemessen := .offen } .nein rfl (by decide)

/-- **Satz (Verträglichkeit mit `maengel`, AP 177):** Das Ergebnis ist genau dann `nein`, wenn `maengel` einen Mangel findet; ist
    es `ja`, ist `maengel` leer; ist es `offen`, ist `maengel` leer und die Angemessenheit nicht entschieden (`offen`). -/
theorem zulaessigWertung_nein_gdw (p : Preisaenderung) :
    (zulaessigWertung p = .nein ↔ maengel p ≠ []) ∧ (zulaessigWertung p = .ja → maengel p = []) ∧
    (zulaessigWertung p = .offen → maengel p = [] ∧ p.angemessen = .offen) := by
  cases h1 : p.steuerAbgabe <;> cases h2 : p.geschuetzt <;> cases h3 : p.unbefristet <;>
    cases h4 : p.mitteilungVollstaendig <;> cases h5 : p.angemessen <;>
    by_cases h6 : p.monateVorWirksamkeit < 1 <;> by_cases h7 : p.monateSeitLetzterAenderung < 6 <;>
    simp [maengel, zulaessigWertung, maengelOhneAngemessenheit, angemessenheit,
      Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool, h1, h2, h3, h4, h5, h6, h7]

/-- Bei Steuern und Abgaben ist alles erlaubt, auch ohne Vorlauf (Abs 6). -/
example : maengel
      { sauber with
        steuerAbgabe := true
        mitteilungVollstaendig := false
        monateVorWirksamkeit := 0
        monateSeitLetzterAenderung := 0 } = [] := by decide

/-- Ein Unternehmen mit 49 Beschäftigten ist Kleinunternehmen, eines mit 50 nicht. -/
example : istKleinunternehmen ⟨true, 49, 99999, 1000000000⟩ = true ∧
    istKleinunternehmen ⟨true, 50, 99999, 1000000000⟩ = false ∧
    istKleinunternehmen ⟨false, 3, 100, 100⟩ = false := by decide

/-- Widerspruch am 28. Tag rechtzeitig, am 29. nicht. -/
example : widerspruchRechtzeitig 28 = true ∧ widerspruchRechtzeitig 29 = false := by decide

/-- Kündigung: Ohne Bindung sofort (mit zwei Wochen Frist), mit 24 Monaten Bindung nach 12, mit
    sechs Monaten Bindung nach sechs. -/
example : fruehesteKuendigungMonate none = 0 ∧ fruehesteKuendigungMonate (some 24) = 12 ∧
    fruehesteKuendigungMonate (some 6) = 6 := by decide

/-- Wechsel: 21 Tage ja, 22 nein; 24 Stunden ja, 25 nein; Information 28 Tage vorher ja, 27 nein;
    Antwort in fünf Arbeitstagen ja, in sechs nein. -/
example : wechselDauerOk 21 = true ∧ wechselDauerOk 22 = false ∧
    technischerWechselOk 24 = true ∧ technischerWechselOk 25 = false ∧
    infoVorBindungsendeOk 28 = true ∧ infoVorBindungsendeOk 27 = false ∧
    antwortRechtzeitig 5 = true ∧ antwortRechtzeitig 6 = false := by decide

/-- Ratenzahlung: Jahresrechnung 12 bzw. 18 Monate, Monatsrechnung sechs, aber nur einmal im Jahr,
    Großkunden keiner. -/
example : ratenMonate true .jahr false false = some 12 ∧ ratenMonate true .jahr true false = some 18 ∧
    ratenMonate true .monat false false = some 6 ∧ ratenMonate true .monat false true = none ∧
    ratenMonate false .jahr false false = none := by decide

end AustrianLawLean.ElWG.Lieferung
