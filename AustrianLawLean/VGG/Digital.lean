import AustrianLawLean.VGG.Frist
import AustrianLawLean.VGG.Behelfe

/-!
# Verbrauchergewährleistung: digitale Leistungen (§§ 18, 19, 20, 22, 24, 27 VGG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Verbrauchergewährleistungsgesetz (VGG,
Gesetzesnummer `20011654`) § 18 (`NOR40237879`), § 19 (`NOR40237880`), § 20 (`NOR40237881`), § 22 (`NOR40237883`),
§ 24 (`NOR40237885`), § 27 (`NOR40237888`). Alle sind seit 1. Jänner 2022 in Kraft und unverändert; das RIS kennt
keine kundgemachte künftige Fassung (Stichtag 1. Jänner 2028). Die Warenreparaturrichtlinie-Umsetzung (BGBl. I
Nr. 60/2026) hat den 3. Abschnitt nicht geändert.

Zitate:
* **§ 18 Abs 1 VGG:** „Wenn die digitale Leistung nach dem Vertrag einmal oder mehrmals einzeln bereitzustellen ist,
  leistet der Unternehmer Gewähr für jeden Mangel, der bei Bereitstellung vorliegt und innerhalb von zwei Jahren nach
  diesem Zeitpunkt hervorkommt.“ **Abs 2:** „Wenn die digitale Leistung nach dem Vertrag fortlaufend über einen
  bestimmten oder unbestimmten Zeitraum bereitzustellen ist, leistet der Unternehmer Gewähr für jeden Mangel, der
  während der Dauer dieser Bereitstellungspflicht auftritt oder hervorkommt.“
* **§ 19 Abs 1 VGG:** „Wenn die digitale Leistung nach dem Vertrag einmal oder mehrmals einzeln bereitzustellen ist und
  innerhalb eines Jahres nach Bereitstellung ein Mangel hervorkommt, wird vermutet, dass er bereits bei Bereitstellung
  vorgelegen ist.“ **Abs 2:** „Wenn die digitale Leistung nach dem Vertrag fortlaufend über einen bestimmten oder
  unbestimmten Zeitraum bereitzustellen ist, trägt bei Hervorkommen eines Mangels während dieses Zeitraums der
  Unternehmer die Beweislast dafür, dass die digitale Leistung während dieses Zeitraums dem Vertrag entsprochen hat.“
  **Abs 3:** „Abs. 1 und 2 sind nicht anzuwenden, wenn der Unternehmer beweist, dass die digitale Umgebung des
  Verbrauchers den technischen Anforderungen der digitalen Leistung nicht entspricht, und wenn er den Verbraucher vor
  Vertragsabschluss klar und verständlich über diese Anforderungen informiert hat.“ **Abs 4 (Satz 3):** „Wenn der
  Unternehmer den Verbraucher vor Vertragsabschluss klar und verständlich über diese Mitwirkungsobliegenheit informiert
  hat und der Verbraucher dieser Obliegenheit nicht nachkommt, trägt der Verbraucher die Beweislast dafür, dass der
  Mangel in dem für die Gewährleistungspflicht des Unternehmers maßgeblichen Zeitpunkt oder Zeitraum vorlag.“
* **§ 20 Abs 4 VGG (Auszug):** „Das Recht, den Preis zu mindern oder den Vertrag aufzulösen, hat der Verbraucher nur
  dann, wenn 1. der Mangel derart schwerwiegend ist […] 5. ein Mangel auftritt, obwohl der Unternehmer versucht hat, den
  mangelfreien Zustand herzustellen.“ **Abs 5:** „Der Verbraucher hat kein Preisminderungsrecht, wenn die digitale
  Leistung nicht gegen eine Zahlung bereitgestellt wurde.“ **Abs 6:** „Wurde die digitale Leistung gegen eine Zahlung
  bereitgestellt, so kann der Verbraucher den Vertrag nicht auflösen, wenn der Mangel nur geringfügig ist. Zweifel über
  die Geringfügigkeit des Mangels gehen zu Lasten des Unternehmers.“
* **§ 22 Abs 2 VGG:** „Die Preisminderung bemisst sich nach dem Verhältnis des Werts der dem Verbraucher bereitgestellten
  digitalen Leistung zum Wert der digitalen Leistung bei Mangelfreiheit.“ **Abs 3:** „Wenn die digitale Leistung nach
  dem Vertrag fortlaufend über einen bestimmten oder unbestimmten Zeitraum bereitzustellen ist, kann der Verbraucher
  den Preis nur für jenen Zeitraum mindern, in dem die digitale Leistung mangelhaft war.“
* **§ 24 Abs 1 VGG:** „Löst der Verbraucher den Vertrag auf, so hat ihm der Unternehmer die aufgrund des Vertrags
  geleisteten Zahlungen zurückzuerstatten.“ **Abs 2:** „Wenn die digitale Leistung nach dem Vertrag fortlaufend über
  einen bestimmten oder unbestimmten Zeitraum bereitzustellen ist und die Leistung für eine gewisse Zeit mangelfrei
  war, hat der Unternehmer den Preis nur anteilig zurückzuerstatten. Allfällige Vorauszahlungen für die Zeit nach
  Vertragsauflösung sind jedoch zur Gänze zurückzuerstatten.“
* **§ 27 Abs 1 VGG:** „Wenn die digitale Leistung nach dem Vertrag fortlaufend über einen bestimmten oder unbestimmten
  Zeitraum bereitzustellen ist, kann der Unternehmer – über die in § 5 Z 4 und § 7 vorgesehenen Aktualisierungen
  hinaus – die digitale Leistung ändern, wenn 1. im Vertrag eine solche Änderung sowie ein triftiger Grund dafür
  vorgesehen sind, 2. die Änderung für den Verbraucher nicht mit zusätzlichen Kosten verbunden ist, 3. der Verbraucher
  klar und verständlich über die Änderung informiert wird und 4. der Verbraucher bei einer nicht nur geringfügigen
  Beeinträchtigung (Abs. 2) in angemessener Frist im Vorhinein mittels eines dauerhaften Datenträgers über die Merkmale
  und den Zeitpunkt der Änderung sowie über sein Vertragsauflösungsrecht nach Abs. 2 oder über die Möglichkeit der
  unveränderten Beibehaltung nach Abs. 4 informiert wird.“ **Abs 2:** „Der Verbraucher ist zur kostenfreien Auflösung
  des Vertrags berechtigt, wenn durch die Änderung sein Zugang zur digitalen Leistung oder deren Nutzung nicht nur
  geringfügig beeinträchtigt werden. Er muss sein Vertragsauflösungsrecht innerhalb von 30 Tagen nach dem Zeitpunkt der
  Änderung, wenn aber die Information nach Abs. 1 Z 4 erst nach der Änderung erteilt wird, innerhalb von 30 Tagen nach
  Zugang der Information ausüben.“ **Abs 4:** „Der Verbraucher ist zur Auflösung des Vertrags nicht berechtigt, wenn ihm
  der Unternehmer die unveränderte Beibehaltung der digitalen Leistung ohne zusätzliche Kosten ermöglicht und die
  digitale Leistung weiterhin dem Vertrag entspricht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `python3 tools/ris.py judikatur "VGG §20" --gericht Justiz` und `"VGG §27"`: kein Treffer. Rechtsprechung zum
3. Abschnitt liegt im RIS nicht vor.

## Befunde

* **Wer die digitale Leistung mit Daten statt Geld „zahlt“, darf auch bei einem kleinen Mangel auflösen, aber nicht
  mindern (`unbezahlt_aufloesung_auch_bei_geringfuegigem_mangel`):** § 20 Abs 5 nimmt ihm die Preisminderung, § 20 Abs 6
  den Auflösungsausschluss bei Geringfügigkeit nur für die gegen Zahlung bereitgestellte Leistung. Beim bezahlten Abo
  ist es umgekehrt: Minderung ja, Auflösung bei geringfügigem Mangel nein.
* **Bei einem Abo trägt der Unternehmer die Beweislast, solange es läuft (`abo_unternehmer_beweislast`)** und nicht nur
  ein Jahr wie beim Download (`download_nach_einem_jahr_verbraucher`). Eine ungeeignete Umgebung, über die vorab klar
  informiert wurde, nimmt ihm das (`umgebung_nimmt_beweislast`).
* **Preisminderung nur für die Monate mit Mangel (`minderung_fortlaufend_monate`):** Wer ein Abo mit 12,90 Euro im Monat hat
  und zwei Monate eine halb so gute Leistung bekommt, mindert um 12,90 Euro (zwei Monate mal halber Preis).
* **Änderung des Dienstes: 30 Tage zur Kündigung (`aufloesungsfrist_mindestens_30_tage`):** Bei später erteilter
  Information beginnt die Frist erst mit dem Zugang der Information; wird gar nicht informiert, beginnt sie nicht zu
  laufen (`none`; Lesart: Der Wortlaut nennt für die Frist nur den Zeitpunkt der Änderung und den Zugang der Information).
* **Ausgewiesen:** `unbezahlt_aufloesung_auch_bei_geringfuegigem_mangel`, `abo_unternehmer_beweislast`,
  `download_nach_einem_jahr_verbraucher` und `umgebung_nimmt_beweislast` entfalten nur `behelfeFeststehend` und `beweislage`;
  `minderung_fortlaufend_monate` und `aufloesungsfrist_mindestens_30_tage` haben etwas Gehalt (Null bei null Monaten,
  schwache Monotonie in den Monaten; Fristende nie vor Änderung plus 30). Bei zwei unmöglichen Abhilfen gilt dasselbe wie
  in `VGG.Behelfe` (Modellannahmen). Ob die Herstellung unverhältnismäßig aufwendig ist, ist wie beim Warenkauf eine
  Wertung (AP 209c): `behelfeW` gibt ja, nein oder offen; `behelfeFeststehend` listet, was feststeht (Beispiel
  `behelfe_offen_beispiel`).

## Modellannahmen

* **Anteilige Erstattung (§ 24 Abs 2):** Das Gesetz sagt nur „anteilig“. Das Modell rechnet mit einem gleichbleibenden
  Monatspreis: Erstattet werden die Monate, in denen die Leistung mangelhaft war, und die Vorauszahlungen für die Zeit
  nach der Auflösung (Lesart).
* **Fristen in Tagen (§ 27 Abs 2):** Der Tag der Änderung zählt nicht mit; die Frist endet mit Ablauf des 30. Tages
  (§ 902 Abs 1 ABGB), Feiertage nicht modelliert.
* **Vermutung bei einmaliger Bereitstellung:** Das Modell zählt ein Jahr als zwölf Monate; der Tag des Ablaufs gehört
  dazu (§ 902 Abs 2 ABGB).

## Nicht modelliert

* § 20 Abs 1 bis 3 im Einzelnen (Aufwand), § 21 (Frist für die Herstellung), § 23 (Form der Auflösung), § 24 Abs 3 bis 6
  (Sperre, Daten, Rückgabe nicht personenbezogener Inhalte), § 25 (Pflichten des Verbrauchers), § 26 (Fristen der
  Erstattung; siehe `Behelfe.rueckzahlungFristEnde`), § 27 Abs 3 und 5 und 6 (Auslegung, Zwingendes, Telekom-Pakete).
* Die Mitwirkungsobliegenheit des Verbrauchers (§ 19 Abs 4 Satz 1 und 2) in ihrer Reichweite: nur als Wahrheitswert.
* Was „Zahlung“ ist: Geld oder digitale Darstellungen eines Werts wie Gutscheine; im Modell Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VGG.Digital

open Mangel (Bereitstellung)
open Frist (Beweislage)
open Behelfe (Behelf Abhilfelage Sekundaergruende)

/-- § 18: Gewährleistungszeitraum bei digitalen Leistungen in Monaten ab Bereitstellung: bei einmaliger oder einzelner
    Bereitstellung zwei Jahre, bei fortlaufender Bereitstellung die Dauer der Pflicht (`none`: unbestimmt, ohne
    Grenze). Anders als bei Waren mit digitalen Elementen (§ 10 Abs 2) gibt es hier keine Mindestdauer. -/
def gewaehrleistungMonate : Bereitstellung → Option Nat
  | .einzeln _ => some 24
  | .fortlaufendBefristet n => some n
  | .fortlaufendUnbestimmt => none

/-- Kommt ein Mangel m Monate nach der Bereitstellung bzw. dem Beginn hervor, innerhalb der Gewährleistung
    (§ 18 Abs 1 und 2)? -/
def gewaehrleistet (b : Bereitstellung) (m : Nat) : Bool :=
  match gewaehrleistungMonate b with
  | some n => decide (m ≤ n)
  | none => true

/-- § 19: Beweislage bei digitalen Leistungen. Abs 1: einmalige Bereitstellung, Mangel binnen eines Jahres: Vermutung.
    Abs 2: fortlaufend: Der Unternehmer beweist die Vertragsmäßigkeit. Abs 3: nicht, wenn die digitale Umgebung des
    Verbrauchers den vorab klar mitgeteilten Anforderungen nicht entspricht (und der Unternehmer das beweist). Abs 4:
    nicht, wenn der Verbraucher einer vorab klar mitgeteilten Mitwirkungsobliegenheit nicht nachkommt. Nach Ablauf der
    Zeiträume trägt der Verbraucher die Beweislast. -/
def beweislage (b : Bereitstellung) (m : Nat) (umgebungUngeeignetBewiesenUndVorabInformiert : Bool)
    (mitwirkungVerletztUndVorabInformiert : Bool) : Beweislage :=
  if umgebungUngeeignetBewiesenUndVorabInformiert || mitwirkungVerletztUndVorabInformiert then .verbraucherBeweist
  else
    match b with
    | .einzeln _ => if m ≤ 12 then .vermutungBeiUebergabe else .verbraucherBeweist
    | _ => if gewaehrleistet b m then .unternehmerBeweistVertragsmaessigkeit else .verbraucherBeweist

/-- § 20 Abs 1 bis 6: Die Behelfe bei einer mangelhaften digitalen Leistung. Herstellung des mangelfreien Zustands,
    solange sie nicht unmöglich oder unverhältnismäßig aufwendig ist; Preisminderung nur bei einem Grund des Abs 4 und
    nur bei Zahlung (Abs 5); Auflösung bei einem Grund des Abs 4, aber bei gegen Zahlung bereitgestellter Leistung nicht,
    wenn der Mangel erwiesenermaßen geringfügig ist (Abs 6). -/
def behelfeW (mangel : Bool) (herstellung : Abhilfelage) (g : Sekundaergruende) (gegenZahlung : Bool)
    (geringfuegigErwiesen : Bool) : Behelf → Grundlagen.Wertung.Wertung
  | .herstellung =>
    if mangel then
      Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool herstellung.moeglich)
        (Grundlagen.Wertung.Wertung.nicht herstellung.unverhaeltnismaessigAbsolut)
    else .nein
  | .preisminderung => if mangel && gegenZahlung then g.vorhanden else .nein
  | .aufloesung =>
    if mangel then
      Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool (!(gegenZahlung && geringfuegigErwiesen))) g.vorhanden
    else .nein
  | .verbesserung => .nein
  | .austausch => .nein

/-- Die Behelfe bei einer mangelhaften digitalen Leistung, die **feststehen** (`behelfeW` ist `ja`), in der Reihenfolge
    Herstellung, Preisminderung, Auflösung. Was von der offenen Wertung des Aufwands abhängt, steht in `behelfeOffen`. -/
def behelfeFeststehend (mangel : Bool) (herstellung : Abhilfelage) (g : Sekundaergruende) (gegenZahlung : Bool)
    (geringfuegigErwiesen : Bool) : List Behelf :=
  [Behelf.herstellung, .preisminderung, .aufloesung].filter
    (fun b => decide (behelfeW mangel herstellung g gegenZahlung geringfuegigErwiesen b = .ja))

/-- Die Behelfe bei einer mangelhaften digitalen Leistung, die **offen** sind (`behelfeW` ist `offen`). -/
def behelfeOffen (mangel : Bool) (herstellung : Abhilfelage) (g : Sekundaergruende) (gegenZahlung : Bool)
    (geringfuegigErwiesen : Bool) : List Behelf :=
  [Behelf.herstellung, .preisminderung, .aufloesung].filter
    (fun b => decide (behelfeW mangel herstellung g gegenZahlung geringfuegigErwiesen b = .offen))

/-- § 22 Abs 2 und 3: Preisminderung bei fortlaufender Leistung in Cent: nur für die Monate des Mangels (Monatsentgelt
    mal Monate mal Minderungsquote nach `Behelfe.minderungCent`). -/
def minderungFortlaufendCent (entgeltMonatCent monateMangelhaft wertMangelhaftCent wertMangelfreiCent : Nat) : Nat :=
  monateMangelhaft * Behelfe.minderungCent entgeltMonatCent wertMangelhaftCent wertMangelfreiCent

/-- § 24 Abs 2: Erstattung bei Auflösung eines fortlaufenden Vertrags in Cent: die Monate, in denen die Leistung
    mangelhaft war (Modell: Zeitanteil), und zur Gänze die Vorauszahlungen für die Zeit nach der Auflösung. -/
def erstattungFortlaufendCent (entgeltMonatCent monateMangelhaft monateVorausbezahltNachAufloesung : Nat) : Nat :=
  entgeltMonatCent * (monateMangelhaft + monateVorausbezahltNachAufloesung)

/-- Eine Änderung der digitalen Leistung (§ 27 Abs 1 VGG). -/
structure Aenderung where
  /-- Z 1: Die Änderung und ein triftiger Grund dafür sind im Vertrag vorgesehen. -/
  imVertragMitTriftigemGrund : Bool
  /-- Z 2: Die Änderung ist für den Verbraucher nicht mit zusätzlichen Kosten verbunden. -/
  ohneZusatzkosten : Bool
  /-- Z 3: Der Verbraucher wird klar und verständlich über die Änderung informiert. -/
  klarInformiert : Bool
  /-- Z 4: Vorabinformation in angemessener Frist auf einem dauerhaften Datenträger über Merkmale, Zeitpunkt und
      Auflösungsrecht oder Beibehaltung. -/
  vorabAufDatentraegerInformiert : Bool
  /-- Die Änderung beeinträchtigt Zugang oder Nutzung nicht nur geringfügig (Abs 2). -/
  nichtNurGeringfuegigBeeintraechtigt : Bool
  deriving DecidableEq, Repr

/-- § 27 Abs 1: Ist die Änderung zulässig? Z 1 bis 3 immer; Z 4 nur bei nicht nur geringfügiger Beeinträchtigung. -/
def Aenderung.zulaessig (a : Aenderung) : Bool :=
  a.imVertragMitTriftigemGrund && a.ohneZusatzkosten && a.klarInformiert &&
    (!a.nichtNurGeringfuegigBeeintraechtigt || a.vorabAufDatentraegerInformiert)

/-- § 27 Abs 2 und 4: Hat der Verbraucher ein Auflösungsrecht? Ja bei nicht nur geringfügiger Beeinträchtigung, außer
    der Unternehmer ermöglicht die unveränderte Beibehaltung ohne Zusatzkosten und die Leistung entspricht weiterhin dem
    Vertrag. -/
def hatAufloesungsrecht (nichtNurGeringfuegig : Bool) (beibehaltungMoeglichUndVertragsgemaess : Bool) : Bool :=
  nichtNurGeringfuegig && !beibehaltungMoeglichUndVertragsgemaess

/-- § 27 Abs 2 Satz 2: Letzter Tag, an dem der Verbraucher die Auflösung erklären kann: 30 Tage nach der Änderung, bei
    erst später erteilter Information 30 Tage nach deren Zugang (Tageszählung). `none`: Die Information ist nicht
    erteilt, die Frist läuft noch nicht. -/
def aufloesungsfristEnde (aenderungTag : Nat) (informationZugangTag : Option Nat) : Option Nat :=
  match informationZugangTag with
  | none => none
  | some t => some (max t aenderungTag + 30)

/-! ## Sätze -/

/-- Befund (§ 20 Abs 5 und 6): Bei einer gegen Daten statt Zahlung bereitgestellten Leistung gibt es keine Minderung,
    aber Auflösung auch bei geringfügigem Mangel; bei Zahlung Minderung, aber keine Auflösung bei erwiesener
    Geringfügigkeit. -/
theorem unbezahlt_aufloesung_auch_bei_geringfuegigem_mangel (h : Abhilfelage) (g : Sekundaergruende)
    (hg : g.vorhanden = .ja) :
    Behelf.preisminderung ∉ behelfeFeststehend true h g false true ∧
    Behelf.aufloesung ∈ behelfeFeststehend true h g false true ∧
    Behelf.preisminderung ∈ behelfeFeststehend true h g true true ∧
    Behelf.aufloesung ∉ behelfeFeststehend true h g true true := by
  simp [behelfeFeststehend, behelfeW, hg, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und]

/-- Befund (§ 19 Abs 2): Bei einem laufenden Abo trägt der Unternehmer die Beweislast, solange es läuft. -/
theorem abo_unternehmer_beweislast (n m : Nat) (h : m ≤ n) :
    beweislage (.fortlaufendBefristet n) m false false = .unternehmerBeweistVertragsmaessigkeit := by
  simp [beweislage, gewaehrleistet, gewaehrleistungMonate, h]

/-- Befund (§ 19 Abs 1): Beim einmaligen Download wird nur im ersten Jahr vermutet, danach trägt der Verbraucher. -/
theorem download_nach_einem_jahr_verbraucher (e m : Nat) (h : 12 < m) :
    beweislage (.einzeln e) m false false = .verbraucherBeweist := by
  simp [beweislage, Nat.not_le.mpr h]

/-- Befund (§ 19 Abs 3 und 4): Mit bewiesener, vorab mitgeteilter Umgebungsanforderung gilt weder Vermutung noch
    Beweislast des Unternehmers. -/
theorem umgebung_nimmt_beweislast (b : Bereitstellung) (m : Nat) (x : Bool) :
    beweislage b m true x = .verbraucherBeweist := by
  simp [beweislage]

/-- Befund (§ 22 Abs 3): Ohne mangelhafte Monate keine Minderung; die Minderung wächst mit der Zahl der Monate. -/
theorem minderung_fortlaufend_monate (e k w f : Nat) :
    minderungFortlaufendCent e 0 w f = 0 ∧ minderungFortlaufendCent e k w f ≤ minderungFortlaufendCent e (k + 1) w f := by
  simp [minderungFortlaufendCent, Nat.succ_mul]

/-- Befund (§ 27 Abs 2): Die Auflösungsfrist endet nie früher als 30 Tage nach der Änderung. -/
theorem aufloesungsfrist_mindestens_30_tage (a : Nat) (t e : Nat)
    (h : aufloesungsfristEnde a (some t) = some e) : a + 30 ≤ e := by
  simp [aufloesungsfristEnde] at h
  omega

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beweislage: alle drei Ausgänge. Download nach 6 Monaten (Vermutung), Abo nach 20 Monaten (Unternehmer), Download
    nach 18 Monaten (Verbraucher), Abo mit ungeeigneter Umgebung (Verbraucher). -/
theorem beispiele_beweislage :
    beweislage (.einzeln 0) 6 false false = .vermutungBeiUebergabe ∧
    beweislage (.fortlaufendBefristet 24) 20 false false = .unternehmerBeweistVertragsmaessigkeit ∧
    beweislage (.einzeln 0) 18 false false = .verbraucherBeweist ∧
    beweislage .fortlaufendUnbestimmt 20 true false = .verbraucherBeweist ∧
    beweislage (.fortlaufendBefristet 12) 14 false false = .verbraucherBeweist ∧
    gewaehrleistet (.einzeln 0) 24 = true ∧ gewaehrleistet (.einzeln 0) 25 = false ∧
    gewaehrleistet .fortlaufendUnbestimmt 500 = true := by
  decide

/-- Behelfe: Herstellung allein, Herstellung und Minderung und Auflösung beim bezahlten Abo, nur Auflösung bei der
    kostenlosen App gegen Daten. Der Aufwand der Herstellung ist hier ausdrücklich nicht unverhältnismäßig
    (`Behelfe.beideMoeglich`). -/
theorem beispiele_behelfe :
    behelfeFeststehend true Behelfe.beideMoeglich Behelfe.keineGruende true false = [.herstellung] ∧
    behelfeFeststehend true Behelfe.beideMoeglich { Behelfe.offeneGruende with unternehmerVerweigert := true } true false =
      [.herstellung, .preisminderung, .aufloesung] ∧
    behelfeFeststehend true Behelfe.beideMoeglich { Behelfe.offeneGruende with unternehmerVerweigert := true } false false =
      [.herstellung, .aufloesung] ∧
    behelfeFeststehend true Behelfe.beideMoeglich { Behelfe.offeneGruende with unternehmerVerweigert := true } true true =
      [.herstellung, .preisminderung] ∧
    behelfeFeststehend false Behelfe.beideMoeglich { Behelfe.offeneGruende with unternehmerVerweigert := true } true true = [] := by
  decide

/-- **Beispiel (offener Aufwand, AP 209c):** Ist der Aufwand der Herstellung offen (Voreinstellung), steht die
    Herstellung nicht fest und ist offen (`behelfeOffen`); Minderung und Auflösung hängen nicht an ihm. Ist die
    Herstellung unmöglich, schlägt das den offenen Aufwand: Sie steht nicht zur Verfügung, nichts ist offen. -/
theorem behelfe_offen_beispiel :
    behelfeFeststehend true {} { Behelfe.offeneGruende with unternehmerVerweigert := true } true false = [.preisminderung, .aufloesung] ∧
    behelfeOffen true {} { Behelfe.offeneGruende with unternehmerVerweigert := true } true false = [.herstellung] ∧
    behelfeOffen true Behelfe.unmoeglich Behelfe.keineGruende true false = [] ∧
    behelfeFeststehend true { moeglich := false } Behelfe.keineGruende true false = [] := by
  decide

/-- **Satz (Monotonie, `behelfeW`):** Entscheidet man den Aufwand der Herstellung, verfeinert sich für jeden Behelf die
    Wertung, ob er besteht (Was feststeht, bleibt). -/
theorem behelfeW_monoton (mangel : Bool) (g : Sekundaergruende) (zahl gf : Bool) (h h' : Abhilfelage)
    (hv : Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert h h') (b : Behelf) :
    Grundlagen.Wertung.Wertung.Verfeinert (behelfeW mangel h g zahl gf b) (behelfeW mangel h' g zahl gf b) := by
  obtain ⟨hm, _, h2⟩ := hv
  cases b <;> simp only [behelfeW] <;>
    first
    | exact Grundlagen.Wertung.Wertung.verfeinert_refl _
    | (cases mangel <;> simp only [Bool.false_eq_true, ↓reduceIte] <;>
        first
        | exact Grundlagen.Wertung.Wertung.verfeinert_refl _
        | (rw [hm]
           exact Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
             (Grundlagen.Wertung.Wertung.nicht_mono h2)))

/-- Preisminderung beim Abo: 12,90 Euro im Monat, zwei Monate lang halber Wert: 2 mal 6,45 Euro = 12,90 Euro; Erstattung
    bei Auflösung: 3 Monate mangelhaft und 2 Monate im Voraus bezahlt: 5 mal 12,90 Euro = 64,50 Euro. -/
theorem beispiele_betraege :
    minderungFortlaufendCent 1290 2 50 100 = 1290 ∧
    erstattungFortlaufendCent 1290 3 2 = 6450 := by
  decide

/-- Änderung: zulässig mit allen Voraussetzungen; unzulässig ohne Vorabinformation bei nicht nur geringfügiger
    Beeinträchtigung, aber zulässig ohne sie bei geringfügiger. Auflösungsrecht: nur bei nicht nur geringfügiger
    Beeinträchtigung ohne Beibehaltung. Frist: Änderung am Tag 100, Information am Tag 90: Ende Tag 130; Information
    erst am Tag 120: Ende Tag 150; ohne Information keine Frist. -/
theorem beispiele_aenderung :
    ({ imVertragMitTriftigemGrund := true, ohneZusatzkosten := true, klarInformiert := true,
       vorabAufDatentraegerInformiert := true, nichtNurGeringfuegigBeeintraechtigt := true } : Aenderung).zulaessig = true ∧
    ({ imVertragMitTriftigemGrund := true, ohneZusatzkosten := true, klarInformiert := true,
       vorabAufDatentraegerInformiert := false, nichtNurGeringfuegigBeeintraechtigt := true } : Aenderung).zulaessig = false ∧
    ({ imVertragMitTriftigemGrund := true, ohneZusatzkosten := true, klarInformiert := true,
       vorabAufDatentraegerInformiert := false, nichtNurGeringfuegigBeeintraechtigt := false } : Aenderung).zulaessig = true ∧
    hatAufloesungsrecht true false = true ∧ hatAufloesungsrecht true true = false ∧ hatAufloesungsrecht false false = false ∧
    aufloesungsfristEnde 100 (some 90) = some 130 ∧ aufloesungsfristEnde 100 (some 120) = some 150 ∧
    aufloesungsfristEnde 100 none = none := by
  decide

end AustrianLawLean.VGG.Digital
