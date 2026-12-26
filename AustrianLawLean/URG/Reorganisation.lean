/-!
# Reorganisationsbedarf und Haftung der Organe (§§ 1, 22, 23, 24 URG)

Fassung: RIS, Unternehmensreorganisationsgesetz (Gesetzesnummer `10003479`), geltende Fassung am 26. Dezember 2026. § 1 (`NOR12039428`), § 22 (`NOR40119981`),
§ 23 (`NOR40181499`), § 24 (`NOR40181500`), § 29 (`NOR12039455`), § 30 (`NOR40280793`), § 31 (`NOR12039457`).

Zitate:
* **§ 1 Abs 3 URG:** „Reorganisationsbedarf ist insbesondere bei einer vorausschauend feststellbaren
  wesentlichen und nachhaltigen Verschlechterung der Eigenmittelquote anzunehmen.“
* **§ 22 Abs 1 URG:** „Wird über das Vermögen einer prüfpflichtigen juristischen Person, die ein
  Unternehmen betreibt, ein Insolvenzverfahren eröffnet, so haften die Mitglieder des vertretungsbefugten
  Organs gegenüber der juristischen Person zur ungeteilten Hand, jedoch je Person nur bis zu 100 000
  Euro, für die durch die Insolvenzmasse nicht gedeckten Verbindlichkeiten, wenn sie innerhalb der
  letzten zwei Jahre vor dem Antrag auf Eröffnung eines Insolvenzverfahrens 1. einen Bericht des
  Abschlußprüfers erhalten haben, wonach die Eigenmittelquote (§ 23) weniger als 8% und die fiktive
  Schuldentilgungsdauer (§ 24) mehr als 15 Jahre beträgt (Vermutung des Reorganisationsbedarfs), und
  nicht unverzüglich ein Reorganisationsverfahren beantragt oder nicht gehörig fortgesetzt haben oder 2.
  einen Jahresabschluß nicht oder nicht rechtzeitig aufgestellt oder nicht unverzüglich den
  Abschlußprüfer mit dessen Prüfung beauftragt haben.“
* **§ 22 Abs 3 URG:** „Die Haftung besteht bei einem Gesamtvertretungsorgan nur für jene Mitglieder, die
  die Einleitung eines Reorganisationsverfahrens abgelehnt haben.“
* **§ 22 Abs 4 URG:** „Sonstige Schadenersatzansprüche nach anderen Gesetzen bleiben unberührt.“
* **§ 23 URG:** „Eigenmittelquote im Sinne dieses Gesetzes ist der Prozentsatz, der sich aus dem
  Verhältnis zwischen dem Eigenkapital (§ 224 Abs. 3 A UGB) einerseits sowie den Posten des
  Gesamtkapitals (§ 224 Abs. 3 UGB), vermindert um die nach § 225 Abs. 6 UGB von den Vorräten absetzbaren
  Anzahlungen andererseits, ergibt.“
* **§ 24 Abs 1 URG:** „Zur Errechnung der fiktiven Schuldentilgungsdauer sind die in der Bilanz
  ausgewiesenen Rückstellungen (§ 224 Abs. 3 B UGB) und Verbindlichkeiten (§ 224 Abs. 3 C UGB),
  vermindert um die im Unternehmen verfügbaren Aktiva nach § 224 Abs. 2 B III Z 2 und B IV UGB und die
  nach § 225 Abs. 6 UGB von den Vorräten absetzbaren Anzahlungen, durch den Mittelüberschuss zu
  dividieren.“
* **§ 24 Abs 2 URG:** „Zur Ermittlung des Mittelüberschusses sind 1. vom Jahresüberschuss“ […]
  „fehlbetrag die Abschreibungen auf das Anlagevermögen und Verluste aus dem Abgang von Anlagevermögen
  hinzuzuzählen und die Zuschreibungen zum Anlagevermögen und Gewinne aus dem Abgang von
  Anlagevermögen abzuziehen und 2. die Veränderung der langfristigen Rückstellungen zu berücksichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Zum Anwendungsbereich:
§ 2 URG (`NOR40119976`) nimmt Kreditinstitute, Pensionskassen, Versicherungsunternehmen,
Wertpapierunternehmen und Finanzinstitute aus; eine im RIS kundgemachte Fassung ab 1. Jänner 2028
(`NOR40280792`) fügt die betrieblichen Vorsorgekassen hinzu. Beides rechnet `URG.Verfahren.ausgenommen`.

## Rechtsprechung

Abgefragt: `ris.py judikatur "URG §22"`, Gericht `Justiz`.
* **OGH RS0120442** (ECLI:AT:OGH0002:2005:RS0120442), im Wortlaut: »Die Haftung des Organs hängt weder von
  der Rechtswidrigkeit seines Verhaltens noch von einem Verschulden ab, sie ist eine reine
  Erfolgshaftung. Dem Organ steht aber der Beweis der fehlenden Kausalität offen.« Das Modell hat
  deshalb kein Verschuldensfeld und den Parameter `kausalitaetGegenbeweis`; wann der Beweis gelingt, steht in `URG.Haftung.entlastet`.
* **OGH RS0113731** (ECLI:AT:OGH0002:2000:RS0113731, 6 Ob 162/00t): § 1 URG »hat nach der Erläuterung der Regierungsvorlage keinen Schutzgesetzcharakter«. Aus § 1 allein können Gläubiger also keinen Schadenersatz ableiten.

## Befunde

* **Hohe Haftung, aber gedeckelt (`haftung_gedeckelt`):** Das einzelne Organmitglied haftet nie für mehr
  als 100 000 Euro und nie für mehr als die durch die Masse nicht gedeckten Verbindlichkeiten.
* **Wer im Gesamtvertretungsorgan zustimmt, haftet nicht (`gesamtvertretung_nur_ablehnende`):** Bei
  Gesamtvertretung haftet nur, wer die Einleitung eines Reorganisationsverfahrens abgelehnt hat.
  Bei Einzelvertretung schränkt Abs 3 nicht ein. Das Modell wendet Abs 3 nach seinem Wortlaut („Die
  Haftung“) auch auf Z 2 an, obwohl die Ablehnung eines Reorganisationsverfahrens dort inhaltlich
  kaum eine Rolle spielt.
* **Mehr Eigenkapital hilft nie nicht (`quote_monoton`):** Steigt das Eigenkapital bei gleichem
  Gesamtkapital, kann die Eigenmittelquote nicht erst unter 8 % rutschen.
* **Zwei Jahre vor dem Antrag (`bericht_im_fenster`):** Ein Prüferbericht, der 24 Monate vor dem
  Insolvenzantrag erstattet wurde, zählt noch, einer vor 25 Monaten nicht mehr.

**Annahmen:** (1) Beträge in Cent, Zeitpunkte in ganzen Monaten; „innerhalb der letzten zwei Jahre“ heißt
„höchstens 24 Monate“. (2) Die Quote wird ganzzahlig verglichen (Kreuzmultiplikation mit 100 und 8). Ist
das bereinigte Gesamtkapital null oder negativ, ist die Quote nicht definiert; das Modell sagt dann
„nicht unter 8 %“ (`false`), ohne dass das Gesetz das regelt. (3) Die Schuldentilgungsdauer ist
Nettoschuld durch Mittelüberschuss. Ist der Mittelüberschuss null oder negativ und die Nettoschuld
positiv, wird nie getilgt: das Modell zählt das als „mehr als 15 Jahre“. Das steht so nicht im Gesetz.
Ist die Nettoschuld nicht positiv, ist die Dauer nicht über 15 Jahre.

## Auslegung

* **Geltung (§ 30 Abs 4):** §§ 23 und 24 gelten in dieser Fassung für Geschäftsjahre, die nach dem 31. Dezember 2015 beginnen. Davor zählten auch unversteuerte Rücklagen zum Eigenkapital. Das Modell rechnet nur die geltende Fassung.

## Nicht modelliert

* Wann Reorganisationsbedarf wirklich besteht; die Kennzahlen begründen nur die Vermutung (`URG.Verfahren.bedarfNachKennzahlen`). Ob das Verfahren rechtzeitig beantragt wurde, ist Eingabe.
* Das Verfahren steht in `URG.Verfahren`, seine Wirkungen in `URG.Wirkungen`, die Personengesellschaft, der Aufsichtsrat, das Gutachten und die Geltendmachung in `URG.Haftung`.
* Die Prüfpflicht (§ 268 UGB), die Abgrenzung der Bilanzposten (§§ 224, 225 UGB) und die Verjährung.
* @nicht-modelliert p29/t1: Verweise auf andere Gesetze meinen deren jeweils geltende Fassung.
* @nicht-modelliert p30/abs1: Inkrafttreten am 1. Oktober 1997.
* @nicht-modelliert p30/abs2: Inkrafttreten der Fassung 2007.
* @nicht-modelliert p30/abs3: Inkrafttreten der Fassung vom 1. August 2010.
* @nicht-modelliert p30/abs4: Inkrafttreten von §§ 23 und 24, siehe ‚Auslegung‘.
* @nicht-modelliert p30/abs5: Inkrafttreten der Liste mit den Vorsorgekassen, siehe `URG.Verfahren.ausgenommen`.
* @nicht-modelliert p31/t1: Zuständig ist der Justizminister.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 22, 23, 24 URG, OGH RS0120442 | `quote_monoton`, `haftung_gedeckelt`, `gesamtvertretung_nur_ablehnende`, `bericht_im_fenster`

namespace AustrianLawLean.URG.Reorganisation

/-- Zahlen aus dem Jahresabschluss für die Kennzahlen nach §§ 23 und 24 URG. Beträge in Cent. -/
structure Kennzahlen where
  /-- Eigenkapital (§ 224 Abs 3 A UGB); kann negativ sein. -/
  eigenkapital : Int
  /-- Gesamtkapital: Summe der Posten des § 224 Abs 3 UGB. -/
  gesamtkapital : Nat
  /-- Von den Vorräten absetzbare Anzahlungen (§ 225 Abs 6 UGB). -/
  anzahlungen : Nat
  /-- Rückstellungen und Verbindlichkeiten laut Bilanz (§ 24 Abs 1). -/
  schulden : Nat
  /-- Im Unternehmen verfügbare Aktiva nach § 224 Abs 2 B III Z 2 und B IV UGB. -/
  verfuegbareAktiva : Nat
  /-- Jahresüberschuss (positiv) oder Jahresfehlbetrag (negativ). -/
  jahresergebnis : Int
  /-- Abschreibungen auf das Anlagevermögen und Verluste aus dem Abgang (§ 24 Abs 2 Z 1). -/
  abschreibungenUndVerluste : Nat
  /-- Zuschreibungen zum Anlagevermögen und Gewinne aus dem Abgang (§ 24 Abs 2 Z 1). -/
  zuschreibungenUndGewinne : Nat
  /-- Veränderung der langfristigen Rückstellungen (§ 24 Abs 2 Z 2), Zunahme positiv. -/
  veraenderungLangfristigeRueckstellungen : Int
  deriving DecidableEq, Repr

/-- § 23: Gesamtkapital, vermindert um die absetzbaren Anzahlungen (Nenner der Eigenmittelquote). -/
def bereinigtesGesamtkapital (k : Kennzahlen) : Int := (k.gesamtkapital : Int) - k.anzahlungen

/-- § 23 URG: Die Eigenmittelquote beträgt weniger als 8 %, ganzzahlig verglichen als
    `100 · Eigenkapital < 8 · bereinigtes Gesamtkapital`. Bei nicht positivem Nenner `false`.
    * @key p23/t1 -/
def eigenmittelquoteUnter8 (k : Kennzahlen) : Bool :=
  decide (0 < bereinigtesGesamtkapital k) && decide (100 * k.eigenkapital < 8 * bereinigtesGesamtkapital k)

/-- § 24 Abs 1: Rückstellungen und Verbindlichkeiten, vermindert um die verfügbaren Aktiva und die
    absetzbaren Anzahlungen (Zähler der fiktiven Schuldentilgungsdauer).
    * @key p24/abs1 -/
def nettoschulden (k : Kennzahlen) : Int :=
  (k.schulden : Int) - k.verfuegbareAktiva - k.anzahlungen

/-- § 24 Abs 2: Mittelüberschuss (Jahresergebnis plus Abschreibungen und Verluste aus dem Abgang,
    minus Zuschreibungen und Gewinne aus dem Abgang, plus Veränderung der langfristigen
    Rückstellungen).
    * @key p24/abs2/satz1
    * @key p24/abs2/z1
    * @key p24/abs2/z2 -/
def mittelueberschuss (k : Kennzahlen) : Int :=
  k.jahresergebnis + k.abschreibungenUndVerluste - k.zuschreibungenUndGewinne +
    k.veraenderungLangfristigeRueckstellungen

/-- § 24 Abs 1 URG: Die fiktive Schuldentilgungsdauer beträgt mehr als 15 Jahre, also
    `Nettoschulden > 15 · Mittelüberschuss`, bei positiven Nettoschulden. Bei nicht positivem
    Mittelüberschuss und positiven Nettoschulden zählt das Modell „mehr als 15 Jahre“ (Annahme 3).
    * @key p24/abs1 -/
def tilgungsdauerUeber15 (k : Kennzahlen) : Bool :=
  decide (0 < nettoschulden k) &&
    (decide (mittelueberschuss k ≤ 0) || decide (15 * mittelueberschuss k < nettoschulden k))

/-- § 22 Abs 1 Z 1 URG: Vermutung des Reorganisationsbedarfs: Eigenmittelquote unter 8 % und fiktive
    Schuldentilgungsdauer über 15 Jahre. -/
def vermutungReorganisationsbedarf (k : Kennzahlen) : Bool :=
  eigenmittelquoteUnter8 k && tilgungsdauerUeber15 k

/-- Beispielabschluss: Eigenkapital 30 000 Euro bei 120 000 Euro Gesamtkapital (25 %). -/
def gesund : Kennzahlen :=
  ⟨3000000, 12000000, 0, 9000000, 500000, 600000, 1000000, 0, 0⟩

/-- Beispielabschluss in der Krise: Eigenkapital minus 3 000 Euro bei 120 000 Euro Gesamtkapital;
    Rückstellungen und Verbindlichkeiten 123 000 Euro, vermindert um 5 000 Euro Bankguthaben
    (verfügbare Aktiva, § 24 Abs 1), also 118 000 Euro; Jahresfehlbetrag
    6 000 Euro, Abschreibungen 10 000 Euro, also Mittelüberschuss 4 000 Euro. -/
def krise : Kennzahlen :=
  ⟨-300000, 12000000, 0, 12300000, 500000, -600000, 1000000, 0, 0⟩

/-- Beispiele: der gesunde Abschluss erfüllt keine der beiden Kennzahlen; der Krisenabschluss beide
    (Eigenmittelquote negativ; 118 000 Euro durch 4 000 Euro sind rund 29,5 Jahre). An den Grenzen:
    genau 8 % sind nicht „weniger als 8 %“, genau 15 Jahre sind nicht „mehr als 15 Jahre“. -/
theorem beispiele_kennzahlen :
    vermutungReorganisationsbedarf gesund = false ∧
    eigenmittelquoteUnter8 gesund = false ∧
    tilgungsdauerUeber15 gesund = false ∧
    vermutungReorganisationsbedarf krise = true ∧
    nettoschulden krise = 11800000 ∧
    mittelueberschuss krise = 400000 ∧
    eigenmittelquoteUnter8 { gesund with eigenkapital := 960000 } = false ∧
    eigenmittelquoteUnter8 { gesund with eigenkapital := 959999 } = true ∧
    tilgungsdauerUeber15 { krise with schulden := 6500000 } = false ∧
    tilgungsdauerUeber15 { krise with schulden := 6500001 } = true := by
  decide

/-- Befund (§ 23): Bei gleichem Gesamtkapital kann mehr Eigenkapital die Eigenmittelquote nicht unter
    8 % drücken: Ist die Quote mit mehr Eigenkapital unter 8 %, ist sie es auch mit weniger. -/
theorem quote_monoton (k : Kennzahlen) (e : Int) (h : k.eigenkapital ≤ e)
    (hu : eigenmittelquoteUnter8 { k with eigenkapital := e } = true) :
    eigenmittelquoteUnter8 k = true := by
  unfold eigenmittelquoteUnter8 bereinigtesGesamtkapital at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  obtain ⟨h1, h2⟩ := hu
  exact ⟨h1, by omega⟩

/-! ## Haftung der Organmitglieder (§ 22) -/

/-- Der Höchstbetrag je Person nach § 22 Abs 1: 100 000 Euro, in Cent. -/
def hoechstbetragCent : Nat := 10000000

/-- Sachverhalt zur Haftung nach § 22 Abs 1 für das Organ als Ganzes. -/
structure Lage where
  /-- Prüfpflichtige juristische Person, die ein Unternehmen betreibt (Parameter). -/
  pruefpflichtigMitUnternehmen : Bool
  /-- Über das Vermögen wurde ein Insolvenzverfahren eröffnet. -/
  insolvenzEroeffnet : Bool
  /-- Monat des Antrags auf Eröffnung des Insolvenzverfahrens. -/
  antragMonat : Nat
  /-- Z 1: Monat des Berichts des Abschlussprüfers samt den darin ausgewiesenen Kennzahlen, falls ein
      solcher Bericht erstattet wurde. -/
  bericht : Option (Nat × Kennzahlen)
  /-- Z 1: Es wurde unverzüglich ein Reorganisationsverfahren beantragt und gehörig fortgesetzt. -/
  reorganisationBetrieben : Bool
  /-- Z 2: Innerhalb der letzten zwei Jahre vor dem Antrag wurde ein Jahresabschluss nicht oder nicht
      rechtzeitig aufgestellt oder der Abschlussprüfer nicht unverzüglich beauftragt (die Frist prüft
      der Aufrufer). -/
  abschlussVersaeumt : Bool
  deriving Repr

/-- § 22 Abs 1 Z 1: Es gibt einen Prüferbericht, der höchstens 24 Monate vor dem Antrag (und nicht
    nach diesem) erstattet wurde und die Vermutung des Reorganisationsbedarfs ausweist. -/
def berichtImFenster (l : Lage) : Bool :=
  match l.bericht with
  | none => false
  | some (m, k) =>
      decide (m ≤ l.antragMonat) && decide (l.antragMonat ≤ m + 24) &&
        vermutungReorganisationsbedarf k

/-- § 22 Abs 1: Haftungsgrund für das Organ: prüfpflichtige Gesellschaft mit Unternehmen, eröffnetes
    Insolvenzverfahren und (Z 1) ein Prüferbericht im Zeitfenster ohne rechtzeitige Reorganisation oder
    (Z 2) ein versäumter Jahresabschluss.
    * @key p22/abs1 -/
def haftungsgrund (l : Lage) : Bool :=
  l.pruefpflichtigMitUnternehmen && l.insolvenzEroeffnet &&
    ((berichtImFenster l && !l.reorganisationBetrieben) || l.abschlussVersaeumt)

/-- § 22 Abs 3: Bei Gesamtvertretung haftet nur, wer die Einleitung eines Reorganisationsverfahrens
    abgelehnt hat.
    * @key p22/abs3 -/
def haftetPerson (gesamtvertretung abgelehnt : Bool) : Bool := !gesamtvertretung || abgelehnt

/-- § 22 Abs 1 mit OGH RS0120442: Haftungsbetrag eines Organmitglieds in Cent: höchstens 100 000
    Euro und höchstens die ungedeckten Verbindlichkeiten. `kausalitaetGegenbeweis`: Das Organ beweist,
    dass sein Verhalten nicht ursächlich war (RS0120442). -/
def haftung (l : Lage) (gesamtvertretung abgelehnt kausalitaetGegenbeweis : Bool)
    (ungedeckt : Nat) : Nat :=
  if haftungsgrund l && haftetPerson gesamtvertretung abgelehnt && !kausalitaetGegenbeweis
  then min ungedeckt hoechstbetragCent else 0

/-- Befund (§ 22 Abs 1): Kein Organmitglied haftet für mehr als 100 000 Euro und nie für mehr als die
    durch die Insolvenzmasse nicht gedeckten Verbindlichkeiten. -/
theorem haftung_gedeckelt (l : Lage) (g a b : Bool) (u : Nat) :
    haftung l g a b u ≤ hoechstbetragCent ∧ haftung l g a b u ≤ u := by
  unfold haftung
  split <;> simp [hoechstbetragCent] <;> omega

/-- Befund (§ 22 Abs 3): Bei Gesamtvertretung haftet ein Mitglied, das die Einleitung des
    Reorganisationsverfahrens nicht abgelehnt hat, nicht. Bei Einzelvertretung schränkt Abs 3 die
    Haftung nicht ein (`haftetPerson false a = true`); ob das Mitglied haftet, hängt dann allein vom
    Haftungsgrund und vom Kausalitätsgegenbeweis ab (siehe `beispiele_haftung`). Das Modell wendet
    Abs 3 wörtlich auf die Haftung insgesamt an, also auch bei Z 2 (versäumter Jahresabschluss). -/
theorem gesamtvertretung_nur_ablehnende (l : Lage) (b : Bool) (u : Nat) :
    haftung l true false b u = 0 ∧ (∀ a : Bool, haftetPerson false a = true) ∧
    haftetPerson true true = true := by
  refine ⟨?_, ?_, rfl⟩
  · simp [haftung, haftetPerson]
  · intro a; simp [haftetPerson]

/-- Befund (§ 22 Abs 1 Z 1): Ein Prüferbericht zählt, wenn er höchstens 24 Monate vor dem Antrag
    erstattet wurde, nicht aber bei 25 Monaten oder wenn er erst nach dem Antrag kommt. -/
theorem bericht_im_fenster :
    berichtImFenster ⟨true, true, 30, some (6, krise), false, false⟩ = true ∧
    berichtImFenster ⟨true, true, 31, some (6, krise), false, false⟩ = false ∧
    berichtImFenster ⟨true, true, 30, some (31, krise), false, false⟩ = false ∧
    berichtImFenster ⟨true, true, 30, some (6, gesund), false, false⟩ = false ∧
    berichtImFenster ⟨true, true, 30, none, false, false⟩ = false := by
  decide

/-- Beispiele für die Haftung: Prüferbericht im Fenster und kein Reorganisationsverfahren führt zur
    Haftung bis 100 000 Euro (bei 250 000 Euro ungedeckt); bei 40 000 Euro ungedeckt nur dafür; wer die
    Reorganisation betrieben hat, haftet nicht; ein versäumter Jahresabschluss genügt (Z 2); ohne
    Prüfpflicht gibt es keine Haftung; der Gegenbeweis der fehlenden Kausalität entlastet. -/
theorem beispiele_haftung :
    haftung ⟨true, true, 30, some (6, krise), false, false⟩ false false false 25000000 = 10000000 ∧
    haftung ⟨true, true, 30, some (6, krise), false, false⟩ false false false 4000000 = 4000000 ∧
    haftung ⟨true, true, 30, some (6, krise), true, false⟩ false false false 25000000 = 0 ∧
    haftung ⟨true, true, 30, none, false, true⟩ false false false 25000000 = 10000000 ∧
    haftung ⟨false, true, 30, some (6, krise), false, false⟩ false false false 25000000 = 0 ∧
    haftung ⟨true, true, 30, some (6, krise), false, false⟩ false false true 25000000 = 0 ∧
    haftung ⟨true, true, 30, some (6, krise), false, false⟩ true true false 25000000 = 10000000 ∧
    haftung ⟨true, true, 30, some (6, krise), false, false⟩ true false false 25000000 = 0 := by
  decide

end AustrianLawLean.URG.Reorganisation
