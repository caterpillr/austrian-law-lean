import AustrianLawLean.ABGB.Erbrecht

/-!
# Hinzu- und Anrechnung von Schenkungen im Erbrecht (§§ 752–755, 781–785, 787–789 ABGB)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (i. d. F. des ErbRÄG 2015).
* §§ 752 (`NOR40193075`), 753 (`NOR40173047`), 754 (`NOR40173048`), 755 (`NOR40173049`):
  Anrechnung beim Erbteil (gewillkürte und gesetzliche Erbfolge der Kinder, VPI-Aufwertung,
  Rechenmethode, keine Herausgabepflicht)
* §§ 781 (`NOR40172995`), 782 (`NOR40172996`), 783 (`NOR40172997`), 784 (`NOR40172998`),
  785 (`NOR40172999`), 787 (`NOR40173001`), 788 (`NOR40173002`), 789 (`NOR40173003`):
  Hinzu- und Anrechnung von Schenkungen im Pflichtteilsrecht, Zweijahresfrist bei Dritten,
  unbefristete Hinzurechnung bei Pflichtteilsberechtigten, Ausnahmen, Erlass, Rechenmethode,
  VPI-Bewertung und Haftung des Geschenknehmers

Zitate (gekürzt, vollständiger Wortlaut im RIS):
* **ABGB § 752:** „Bei der gewillkürten und bei der gesetzlichen Erbfolge muss sich der Erbe eine
  Schenkung unter Lebenden (§ 781) anrechnen lassen, wenn der Verstorbene das letztwillig angeordnet
  oder mit dem Geschenknehmer vereinbart hat.“
* **ABGB § 753:** „Bei der gesetzlichen Erbfolge der Kinder muss sich ein Kind auf Verlangen eines
  anderen Kindes eine Schenkung unter Lebenden (§ 781) anrechnen lassen, es sei denn, dass der
  Verstorbene die Schenkung aus Einkünften ohne Schmälerung des Stammvermögens gemacht hat oder den
  Erlass dieser Anrechnung letztwillig verfügt oder mit dem Geschenknehmer vereinbart hat.“
* **ABGB § 755:** „(1) Das bei der Anrechnung zu berücksichtigende Vermögen ist auf den Zeitpunkt zu
  bewerten, in dem die Schenkung wirklich gemacht wurde. Dieser Wert ist sodann auf den
  Todeszeitpunkt nach einem von der Statistik Austria verlautbarten Verbraucherpreisindex
  aufzuwerten und der Verlassenschaft hinzuzurechnen. (2) Von dem Erbteil des anrechnungspflichtigen
  Erben ist das anzurechnende Vermögen abzuziehen. Der anrechnungspflichtige Erbe ist nicht zur
  Herausgabe seines Geschenks verpflichtet.“
* **ABGB § 782:** „(1) Auf Verlangen eines Pflichtteilsberechtigten sind Schenkungen, die der
  Verstorbene in den letzten beiden Jahren vor seinem Tod an Personen, die nicht dem Kreis der
  Pflichtteilsberechtigten angehören (§ 757), wirklich gemacht hat, bei der Berechnung der
  Verlassenschaft hinzuzurechnen. (2) Dieses Recht steht einem Nachkommen nur bei Schenkungen zu,
  die der Verstorbene zu einer Zeit gemacht hat, zu der er ein pflichtteilsberechtigtes Kind gehabt
  hat, dem Ehegatten oder eingetragenen Partner nur bei Schenkungen, die während seiner Ehe oder
  eingetragenen Partnerschaft mit dem Verstorbenen gemacht worden sind.“
* **ABGB § 783 Abs 1 Satz 1:** „Auf Verlangen eines Pflichtteilsberechtigten oder eines Erben sind
  Schenkungen an Personen, die dem Kreis der Pflichtteilsberechtigten angehören (§ 757), der
  Verlassenschaft hinzuzurechnen und auf den Pflichtteil der beschenkten Person oder derjenigen
  Person, die an deren Stelle tritt, anzurechnen.“
* **ABGB § 784:** „Schenkungen, die der Verstorbene aus Einkünften ohne Schmälerung des
  Stammvermögens, zu gemeinnützigen Zwecken, in Entsprechung einer sittlichen Pflicht oder aus
  Gründen des Anstandes gemacht hat, sind weder hinzu- noch anzurechnen, sofern der Verstorbene und
  der Geschenknehmer nichts anderes vereinbart haben.“
* **ABGB § 785:** „Schenkungen an einen Pflichtteilsberechtigten sind auf dessen Pflichtteil
  insoweit nicht anzurechnen, als der Verstorbene den Erlass dieser Anrechnung letztwillig verfügt
  oder mit ihm vereinbart hat. In einem solchen Fall ist die von der Anrechnung befreite Zuwendung
  bei der Ermittlung des Pflichtteils dieses von der Anrechnung befreiten Pflichtteilsberechtigten
  nicht hinzuzurechnen.“
* **ABGB § 787:** „(1) Eine Schenkung, die der Verlassenschaft nach den vorstehenden Bestimmungen
  hinzugerechnet wird, ist ihr rechnerisch hinzuzuschlagen. Von der dadurch vergrößerten
  Verlassenschaft sind die Pflichtteile zu ermitteln. (2) Von einem auf solche Art und Weise
  vergrößerten Pflichtteil ist die Schenkung an den pflichtteilsberechtigten Geschenknehmer, soweit
  sie auf seinen Pflichtteil anzurechnen ist, abzuziehen.“
* **ABGB § 788:** „Die geschenkte Sache ist auf den Zeitpunkt zu bewerten, in dem die Schenkung
  wirklich gemacht wurde. Dieser Wert ist sodann auf den Todeszeitpunkt nach einem von der Statistik
  Austria verlautbarten Verbraucherpreisindex anzupassen.“
* **ABGB § 789 Abs 1 Satz 1 und Abs 3:** „Wenn bei Bestimmung der Pflichtteile Schenkungen hinzu-
  oder angerechnet werden, die Verlassenschaft aber zur Deckung der Pflichtteile nicht ausreicht,
  kann der verkürzte Pflichtteilsberechtigte vom Geschenknehmer die Zahlung des Fehlbetrags
  verlangen. […] (3) Bezahlt der Geschenknehmer den Fehlbetrag oder den Anteil, für den er nach
  Abs. 2 einzustehen hat, nicht, so haftet er nur mit der zugewendeten Sache.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0133335** (`2Ob195/19v; 2Ob171/20s; 2Ob106/20g; 2Ob166/20f; 2Ob79/24t`, 28. Mai 2024,
  `ECLI:AT:OGH0002:2020:RS0133335`, Normen: `ABGB §782; ABGB §783`): Eine Schenkung ist nach
  § 783 Abs 1 Satz 1 ABGB **nur dann unbefristet** hinzuzurechnen, wenn der Beschenkte **sowohl im
  Zeitpunkt der Schenkung als auch im Zeitpunkt des Todes** des Erblassers zum Kreis der
  Pflichtteilsberechtigten gehörte (`unbefristet_nur_bei_beiden_zeitpunkten_rs0133335`).
* **OGH RS0133712** (`2Ob119/20v; 2Ob111/21v; 2Ob210/23f; 2Ob51/25a`, 26. Juni 2025,
  `ECLI:AT:OGH0002:2021:RS0133712`, Norm: `ABGB §782`): Eine Schenkung ist „wirklich gemacht“ im
  Sinne des § 782 ABGB, wenn der Geschenkgeber das **Vermögensopfer** endgültig erbracht hat
  (maßgeblich ist der endgültige und unwiderrufliche Übergang der Rechtszuständigkeit, nicht bloß
  der Vertragsabschluss).
* **OGH RS0133711** (`2Ob119/20v; 2Ob111/21v; 2Ob6/22d; 2Ob210/23f`, 21. November 2023,
  `ECLI:AT:OGH0002:2021:RS0133711`, Norm: `ABGB §782`): Nach der seit dem ErbRÄG 2015 geltenden
  Rechtslage verhindert ein vom Erblasser bei einer Schenkung unter Lebenden an der geschenkten
  Sache **vorbehaltenes Fruchtgenussrecht nicht (mehr)**, dass er die Schenkung „wirklich gemacht“
  und somit das Vermögensopfer erbracht hat (`fruchtgenuss_vs_aenderungsvorbehalt_782`).
* **OGH RS0135236** (`2Ob66/24f; 2Ob115/25p`, 26. März 2026, `ECLI:AT:OGH0002:2024:RS0135236`,
  Norm: `ABGB §782 Abs1`): Ein alle Punkte umfassender, vom Stifter allein auszuübender
  **Änderungsvorbehalt** steht auch im Anwendungsbereich des ErbRÄG 2015 der Erbringung eines
  Vermögensopfers entgegen; die zweijährige Frist beginnt erst mit dem Tod des Erblassers
  (`fruchtgenuss_vs_aenderungsvorbehalt_782`).
* **OGH RS0012960** (`…; 2Ob124/20d`, 25. Februar 2021, `ECLI:AT:OGH0002:1992:RS0012960`, Norm:
  `ABGB §782`): Vom Wert der Schenkung ist bei Berechnung des durch Schenkungen erhöhten
  Pflichtteils eine allenfalls zum Todeszeitpunkt bestandene **Überschuldung** des Nachlasses in
  Abzug zu bringen (`ueberschuldung_abzug_von_schenkung`).

## Befunde

* **Für Kinder (Pflichtteilsberechtigte) gibt es keine Jahresfrist `N` (`kind_schenkung_immer_unbefristet`):**
  Schenkt eine Mutter ihrem Sohn 100 000 €, wird diese Schenkung nach § 783 ABGB (und bei
  gesetzlicher Erbfolge auf Verlangen des anderen Kindes nach § 753 ABGB) **zeitlich unbegrenzt**
  berücksichtigt — egal ob `N = 1`, `N = 5`, `N = 20` oder `N = 50` Jahre vor dem Tod! Die Anzahl
  der Jahre `N` wirkt sich bei einem Kind nur mittelbar über die **VPI-Aufwertung** (§ 755 Abs 1,
  § 788 ABGB) aus.
* **Die 2-Jahres-Frist (`N ≤ 2`) gilt nur für Nicht-Pflichtteilsberechtigte (§ 782 ABGB):**
  Erst bei Schenkungen an Dritte (z. B. Freunde, Vereine, Lebensgefährten — oder nach OGH RS0133335
  auch an einen späteren Ehepartner *vor* der Eheschließung) trennt die Zweijahresfrist ab
  Vermögensopfer zwischen hinzurechnungspflichtig und verfristet.
* **Wende beim Fruchtgenuss seit dem ErbRÄG 2015 (OGH RS0133711 vs. RS0135236):** Ein
  vorbehaltenes Fruchtgenussrecht hindert das Vermögensopfer nach geltendem Recht *nicht mehr*
  (die 2-Jahres-Frist läuft also trotzdem ab!); ein umfassender Änderungsvorbehalt des Stifters
  hingegen verschiebt den Fristbeginn bis zum Tod.
* **Krasser Unterschied bei Überempfang — § 755 Abs 2 Satz 2 vs. § 789 ABGB (`ueberempfang_gesetzlich_vs_pflichtteil`):**
  Übersteigt das Geschenk den Nachlass, muss das beschenkte Kind bei **gesetzlicher Erbfolge**
  nichts herausgeben (§ 755 Abs 2 Satz 2); im **Pflichtteilsrecht** haftet der Geschenknehmer
  dagegen nach § 789 Abs 1 persönlich auf den Fehlbetrag (begrenzt durch die zugewendete Sache,
  Abs 3).

## Nicht modelliert

* Hinzu- und Anrechnung von Schenkungen auf den Todesfall (§ 956 ABGB, OGH RS0103393) sowie
  Ausstattungsanspruch nach § 1220 ABGB (§ 789 Abs 1 Satz 2).
* Mehrere konkurrierende Geschenknehmer mit anteiliger Haftung (§ 789 Abs 2) und unredlicher
  Verbrauch der geschenkten Sache (§ 791 ABGB).
* Detailbewertung vorbehaltenen Wohnrechts Dritter nach Restnutzungsdauer (OGH RS0133516) und
  Anerbenrecht (OGH RS0143715).
* Formvorschriften im Detail für Aufhebungsverträge (§ 752 Satz 2, § 785 Satz 3) — als Parameter
  geführt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.Schenkungsanrechnung

open ABGB.Erbrecht

/-! ## VPI-Aufwertung (§ 755 Abs 1, § 788 ABGB) -/

/-- Wertanpassung einer Schenkung nach dem Verbraucherpreisindex (§ 755 Abs 1, § 788 ABGB):
    `wertBeiSchenkungCent * vpiTod / vpiSchenkung` (ganzzahlig in Cent; Indexwerte z. B. in
    Zehntelpunkten `1000` für `100,0`). -/
def aufgewerteterWertCent (wertBeiSchenkungCent vpiSchenkung vpiTod : Nat)
    (_hv : 0 < vpiSchenkung) : Nat :=
  (wertBeiSchenkungCent * vpiTod) / vpiSchenkung

/-- Gesetzessatz zu § 755 Abs 1, § 788 ABGB: Steigt der Verbraucherpreisindex zwischen Schenkung
    und Tod (`vpiSchenkung ≤ vpiTod`), ist der anzurechnende Wert mindestens so hoch wie der
    ursprüngliche Schenkungswert. -/
theorem vpi_aufwertung_mindestens_ursprungswert (wert vpiS vpiT : Nat)
    (hv : 0 < vpiS) (hle : vpiS ≤ vpiT) :
    wert ≤ aufgewerteterWertCent wert vpiS vpiT hv := by
  unfold aufgewerteterWertCent
  rw [Nat.le_div_iff_mul_le hv]
  exact Nat.mul_le_mul_left wert hle

/-! ## Hinzurechnungspflicht & Fristen (§§ 781–785 ABGB + OGH RS0133335, RS0133712, RS0133711, RS0135236) -/

/-- Ausnahmen nach § 784 ABGB (weder hinzu- noch anzurechnen, außer anders vereinbart). -/
inductive SchenkungsAusnahme784 where
  | keine
  | ausEinkuenftenOhneStammvermoegen
  | gemeinnuetzig
  | sittlichePflichtOderAnstand
  deriving DecidableEq, Repr

/-- Zeitpunkt der Erbringung des Vermögensopfers für § 782 Abs 1 ABGB (OGH RS0133712, RS0133711,
    RS0135236). -/
structure VermoegensopferLage where
  /-- Volle Monate seit dem endgültigen, unwiderruflichen Übergang der Rechtszuständigkeit
      (OGH RS0133712) — bzw. `0`, wenn noch gar kein Übergang stattfand.
      Hinweis OGH RS0133711: Ein bloß vorbehaltenes *Fruchtgenussrecht* hindert seit dem
      ErbRÄG 2015 das Vermögensopfer *nicht mehr* (die Monate zählen daher ganz normal!). -/
  monateSeitUebergang : Nat
  /-- OGH RS0135236 (`2Ob66/24f`, `2Ob115/25p`): Besteht ein alle Punkte umfassender, vom Stifter
      allein auszuübender Änderungsvorbehalt (oder kein endgültiger Übergang nach RS0133712)?
      Falls `true`, hat die 2-Jahres-Frist erst mit dem Tod begonnen. -/
  vermoegensopferAufgeschoben : Bool
  deriving DecidableEq, Repr

/-- Sachverhalt einer Schenkung für die pflichtteilsrechtliche Hinzu- und Anrechnung
    (§§ 781–785 ABGB). -/
structure SchenkungPflichtteil where
  /-- Gehörte der Beschenkte im Zeitpunkt der **Schenkung** zum Kreis der Pflichtteilsberechtigten
      nach § 757 ABGB (OGH RS0133335)? -/
  empfaengerBeiSchenkungPflichtteilsberechtigt : Bool
  /-- Gehörte der Beschenkte im Zeitpunkt des **Todes** zum Kreis der Pflichtteilsberechtigten
      nach § 757 ABGB (OGH RS0133335)? -/
  empfaengerBeiTodPflichtteilsberechtigt : Bool
  /-- § 782 Abs 2: Bestand für den Verlangenden schon im Schenkungszeitpunkt die Berechtigung
      (bei Nachkommen: Verstorbener hatte bereits ein pflichtteilsberechtigtes Kind; bei Ehegatte:
      Schenkung während der Ehe)? -/
  verlangenderDamalsBerechtigt782Abs2 : Bool
  /-- Ausnahmegrund nach § 784 ABGB. -/
  ausnahme784 : SchenkungsAusnahme784
  /-- § 784 letzter Halbsatz: Haben Verstorbener und Geschenknehmer die Anrechnung trotzdem
      vereinbart? -/
  trotzAusnahmeVereinbart : Bool
  /-- Angaben zum Vermögensopfer (für die 2-Jahres-Frist des § 782 Abs 1). -/
  opfer : VermoegensopferLage
  /-- § 785: Wurde dem pflichtteilsberechtigten Geschenknehmer die Anrechnung auf *seinen eigenen*
      Pflichtteil wirksam erlassen? (Wirkt nur für den Beschenkten selbst, nicht gegen Dritte!) -/
  anrechnungErlassen785 : Bool
  deriving DecidableEq, Repr

/-- Ehrliches Ergebnis der Prüfung, ob eine Schenkung im Pflichtteilsrecht hinzuzurechnen ist
    (§§ 782–785 ABGB). -/
inductive HinzurechnungsBefund where
  /-- § 784: Ausnahme (Einkünfte ohne Stammvermögen, gemeinnützig, sittliche Pflicht/Anstand). -/
  | ausgenommen784
  /-- § 782 Abs 1: Schenkung an Nicht-Pflichtteilsberechtigten liegt mehr als 2 Jahre (> 24 Monate)
      nach Erbringung des Vermögensopfers zurück. -/
  | verfristetUeberZweiJahre782
  /-- § 782 Abs 2: Verlangender war im Schenkungszeitpunkt noch nicht erfasst (kein Kind bzw.
      Schenkung vor Eheschließung). -/
  | ausgeschlossen782Abs2
  /-- § 785 Satz 2: Bei Berechnung des Pflichtteils des *von der Anrechnung befreiten*
      Geschenknehmers selbst nicht hinzuzurechnen. -/
  | befreitFuerEigenenPflichtteil785
  /-- § 783 Abs 1 (OGH RS0133335): Zeitlich **unbefristet** hinzuzurechnen (Beschenkter war bei
      Schenkung *und* beim Tod pflichtteilsberechtigt). -/
  | hinzuzurechnenUnbefristet783
  /-- § 782 Abs 1 (OGH RS0133712, RS0135236): Innerhalb der 2-Jahres-Frist (oder Vermögensopfer
      aufgeschoben) hinzuzurechnen. -/
  | hinzuzurechnenFristgerecht782
  deriving DecidableEq, Repr

/-- Prüfung der pflichtteilsrechtlichen Hinzurechnungspflicht nach §§ 782–785 ABGB samt OGH
    RS0133335, RS0133712, RS0133711 und RS0135236.
    `verlangenderIstBeschenkter`: `true`, wenn der *Beschenkte selbst* seinen eigenen Pflichtteil
    berechnet (relevant für § 785 Satz 2); `false`, wenn ein *anderer* Pflichtteilsberechtigter
    (z. B. Sohn 2 bei Schenkung an Sohn 1) die Hinzurechnung verlangt. -/
def pruefeHinzurechnungPflichtteil (s : SchenkungPflichtteil)
    (verlangenderIstBeschenkter : Bool) : HinzurechnungsBefund :=
  if s.ausnahme784 != .keine && !s.trotzAusnahmeVereinbart then
    .ausgenommen784
  else if s.empfaengerBeiSchenkungPflichtteilsberechtigt && s.empfaengerBeiTodPflichtteilsberechtigt then
    -- § 783 Abs 1 + OGH RS0133335: zeitlich unbefristet!
    if verlangenderIstBeschenkter && s.anrechnungErlassen785 then
      .befreitFuerEigenenPflichtteil785
    else
      .hinzuzurechnenUnbefristet783
  else
    -- § 782 ABGB (Nicht-Pflichtteilsberechtigter oder nur zu einem der beiden Zeitpunkte, RS0133335)
    if !s.verlangenderDamalsBerechtigt782Abs2 then
      .ausgeschlossen782Abs2
    else if s.opfer.vermoegensopferAufgeschoben || s.opfer.monateSeitUebergang ≤ 24 then
      .hinzuzurechnenFristgerecht782
    else
      .verfristetUeberZweiJahre782

/-- Ist eine Schenkung nach `pruefeHinzurechnungPflichtteil` hinzuzurechnen? -/
def istHinzuzurechnen : HinzurechnungsBefund → Bool
  | .hinzuzurechnenUnbefristet783 => true
  | .hinzuzurechnenFristgerecht782 => true
  | _ => false

/-! ## Rechenmethoden für zwei Kinder: Gesetzliche Erbfolge (§§ 753, 755) vs. Pflichtteil (§§ 787, 789) -/

/-- Ergebnis der gesetzlichen Anrechnung bei zwei Kindern (§§ 753, 755 ABGB, kein Ehegatte),
    wenn Kind 1 eine anzurechnende Schenkung `geschenkAufgewertetCent` erhalten hat und Kind 2
    Anrechnung verlangt. -/
structure GesetzlicheAnrechnungZweiKinder where
  /-- Auszahlung aus der Verlassenschaft an das beschenkte Kind 1 (nie negativ, § 755 Abs 2). -/
  auszahlungKind1Cent : Nat
  /-- Auszahlung aus der Verlassenschaft an das unbeschenkte Kind 2. -/
  auszahlungKind2Cent : Nat
  /-- Herausgabepflicht von Kind 1 bei Überempfang (§ 755 Abs 2 Satz 2: immer `0`!). -/
  herausgabeKind1Cent : Nat
  deriving DecidableEq, Repr

/-- Rechenmethode des § 755 ABGB bei gesetzlicher Erbfolge zweier Kinder (reiner Nachlass
    `nachlassCent`, aufgewertetes Geschenk `geschenkCent` an Kind 1):
    * Reicht der Nachlass (`geschenkCent ≤ nachlassCent`), erhält Kind 2 `(nachlass + geschenk)/2`
      und Kind 1 den Rest `nachlass - auszahlungKind2` (also `(nachlass - geschenk)/2`), sodass
      beide zusammen `nachlass` erhalten.
    * Bei Überempfang (`nachlassCent < geschenkCent`) erhält Kind 2 den gesamten Nachlass, Kind 1
      erhält `0` aus dem Nachlass und schuldet nach § 755 Abs 2 Satz 2 **keine Herausgabe**. -/
def rechneGesetzlichZweiKinder (nachlassCent geschenkCent : Nat) (anrechnungAktiv : Bool) :
    GesetzlicheAnrechnungZweiKinder :=
  if !anrechnungAktiv then
    { auszahlungKind1Cent := nachlassCent / 2,
      auszahlungKind2Cent := nachlassCent - nachlassCent / 2,
      herausgabeKind1Cent := 0 }
  else if geschenkCent ≤ nachlassCent then
    let kind2 := (nachlassCent + geschenkCent) / 2
    { auszahlungKind1Cent := nachlassCent - kind2,
      auszahlungKind2Cent := kind2,
      herausgabeKind1Cent := 0 }
  else
    -- § 755 Abs 2 Satz 2: Überempfang → Kind 1 bekommt 0 aus Nachlass, keine Herausgabepflicht!
    { auszahlungKind1Cent := 0,
      auszahlungKind2Cent := nachlassCent,
      herausgabeKind1Cent := 0 }

/-- Ergebnis der pflichtteilsrechtlichen Berechnung nach §§ 787, 789 ABGB und OGH RS0012960 für
    einen Pflichtteilsberechtigten mit Quote `pflichtteilsQuote` (bei zwei Kindern ohne Ehegatte:
    `1/4`). -/
structure PflichtteilMitSchenkung where
  /-- Bereinigte Bemessungsgrundlage in Cent (Nachlass + hinzurechnungspflichtige Schenkung,
      abzüglich allfälliger Überschuldung des Nachlasses nach OGH RS0012960). -/
  bemessungsgrundlageCent : Nat
  /-- Erhöhter Pflichtteil vor Abzug eigener Geschenke (§ 787 Abs 1 ABGB). -/
  erhoehterPflichtteilCent : Nat
  /-- Verbleibender Geldpflichtteil nach Abzug eigener anrechnungspflichtiger Geschenke
      (§ 787 Abs 2 ABGB). -/
  geldpflichtteilCent : Nat
  /-- Aus dem vorhandenen Nachlass deckbarer Teil. -/
  ausNachlassCent : Nat
  /-- Fehlbetrag, für den der Geschenknehmer nach § 789 Abs 1 ABGB haftet (begrenzt durch den
      Wert der zugewendeten Sache nach § 789 Abs 3 ABGB). -/
  haftungGeschenknehmer789Cent : Nat
  deriving DecidableEq, Repr

/-- Rechenmethode nach §§ 787, 789 ABGB samt OGH RS0012960:
    * `reinerNachlassCent` (positiv) und `ueberschuldungCent` (`0` bei aktivem Nachlass, sonst
      Betrag der Überschuldung, der nach OGH RS0012960 vom Schenkungswert abzuziehen ist).
    * `hinzurechenbaresGeschenkCent`: aufgewerteter Wert des nach § 782/§ 783 hinzuzurechnenden
      Geschenks (`0`, wenn nicht hinzuzurechnen).
    * `eigenesAnzurechnendesGeschenkCent`: auf den eigenen Pflichtteil nach § 787 Abs 2 abzuziehen. -/
def rechnePflichtteilMitSchenkung (reinerNachlassCent ueberschuldungCent : Nat)
    (hinzurechenbaresGeschenkCent eigenesAnzurechnendesGeschenkCent : Nat)
    (pflichtteilsQuote : Quote) : PflichtteilMitSchenkung :=
  -- OGH RS0012960: Überschuldung des Nachlasses wird vom Wert der Schenkung abgezogen
  let geschenkNetto := hinzurechenbaresGeschenkCent - ueberschuldungCent
  let bemessung := reinerNachlassCent + geschenkNetto
  let erhoeht := pflichtteilsQuote.centAnteil bemessung
  let verbleibend := erhoeht - eigenesAnzurechnendesGeschenkCent
  let ausNachlass := min reinerNachlassCent verbleibend
  let fehlbetrag := verbleibend - ausNachlass
  let haftung789 := min fehlbetrag hinzurechenbaresGeschenkCent
  { bemessungsgrundlageCent := bemessung,
    erhoehterPflichtteilCent := erhoeht,
    geldpflichtteilCent := verbleibend,
    ausNachlassCent := ausNachlass,
    haftungGeschenknehmer789Cent := haftung789 }

/-! ## Hauptsätze und Rechtsprechungssätze -/

/-- Hauptsatz 1 (§ 783 Abs 1 ABGB, OGH RS0133335):
    Für eine reguläre Schenkung (ohne §-784-Ausnahme) an ein Kind (Sohn 1) spielt die Zeitdauer
    `monate` bis zum Tod für die Hinzurechnungspflicht zugunsten eines anderen Kindes (Sohn 2)
    **überhaupt keine Rolle** — sie ist für *jedes* beliebige `monate : Nat` (1 Jahr, 5 Jahre,
    30 Jahre, …) unbefristet hinzuzurechnen, selbst wenn die Mutter Sohn 1 die Anrechnung nach
    § 785 ABGB erlassen hat! -/
theorem kind_schenkung_immer_unbefristet (monate : Nat) (aufgeschoben erlassen785 : Bool) :
    let s : SchenkungPflichtteil :=
      { empfaengerBeiSchenkungPflichtteilsberechtigt := true,
        empfaengerBeiTodPflichtteilsberechtigt := true,
        verlangenderDamalsBerechtigt782Abs2 := true,
        ausnahme784 := .keine,
        trotzAusnahmeVereinbart := false,
        opfer := ⟨monate, aufgeschoben⟩,
        anrechnungErlassen785 := erlassen785 }
    pruefeHinzurechnungPflichtteil s false = .hinzuzurechnenUnbefristet783 := by
  simp [pruefeHinzurechnungPflichtteil]

/-- Rechtsprechungssatz (OGH RS0133335, `2Ob195/19v; …; 2Ob79/24t`,
    `ECLI:AT:OGH0002:2020:RS0133335`):
    War der Beschenkte im Zeitpunkt der Schenkung noch *nicht* pflichtteilsberechtigt (z. B. ein
    späterer Ehepartner vor der Heirat), gilt § 783 Abs 1 nicht — liegt das Vermögensopfer mehr als
    24 Monate zurück, ist die Schenkung nach § 782 Abs 1 verfristet! -/
theorem unbefristet_nur_bei_beiden_zeitpunkten_rs0133335 (monate : Nat) (hm : 24 < monate) :
    let s : SchenkungPflichtteil :=
      { empfaengerBeiSchenkungPflichtteilsberechtigt := false,
        empfaengerBeiTodPflichtteilsberechtigt := true,
        verlangenderDamalsBerechtigt782Abs2 := true,
        ausnahme784 := .keine,
        trotzAusnahmeVereinbart := false,
        opfer := ⟨monate, false⟩,
        anrechnungErlassen785 := false }
    pruefeHinzurechnungPflichtteil s false = .verfristetUeberZweiJahre782 := by
  have hnle : ¬ (monate ≤ 24) := by omega
  simp [pruefeHinzurechnungPflichtteil, hnle]

/-- Rechtsprechungssatz (OGH RS0133711, `2Ob119/20v; …; 2Ob210/23f`,
    `ECLI:AT:OGH0002:2021:RS0133711` und OGH RS0135236, `2Ob66/24f; 2Ob115/25p`,
    `ECLI:AT:OGH0002:2024:RS0135236`):
    Bei einer Schenkung an einen Nicht-Pflichtteilsberechtigten vor 36 Monaten (3 Jahren):
    * Mit endgültigem Übergang (auch trotz vorbehaltenem Fruchtgenussrecht seit dem ErbRÄG 2015,
      OGH RS0133711: `vermoegensopferAufgeschoben := false`) ist die Schenkung **verfristet**.
    * Bei einem umfassenden, vom Stifter allein auszuübenden Änderungsvorbehalt (OGH RS0135236:
      `vermoegensopferAufgeschoben := true`) hat die 2-Jahres-Frist noch nicht begonnen →
      **hinzuzurechnen**! -/
theorem fruchtgenuss_vs_aenderungsvorbehalt_782 :
    let basis : SchenkungPflichtteil :=
      { empfaengerBeiSchenkungPflichtteilsberechtigt := false,
        empfaengerBeiTodPflichtteilsberechtigt := false,
        verlangenderDamalsBerechtigt782Abs2 := true,
        ausnahme784 := .keine,
        trotzAusnahmeVereinbart := false,
        opfer := ⟨36, false⟩,
        anrechnungErlassen785 := false }
    pruefeHinzurechnungPflichtteil basis false = .verfristetUeberZweiJahre782 ∧
    pruefeHinzurechnungPflichtteil { basis with opfer := ⟨24, false⟩ } false =
      .hinzuzurechnenFristgerecht782 ∧
    pruefeHinzurechnungPflichtteil { basis with opfer := ⟨120, true⟩ } false =
      .hinzuzurechnenFristgerecht782 := by
  decide

/-- Hauptsatz 2 (§ 755 ABGB — Vollständige Nachlassverteilung und keine Herausgabepflicht):
    Bei gesetzlicher Erbfolge zweier Kinder summieren sich die Auszahlungen aus der Verlassenschaft
    für **alle** Nachlass- und Geschenkwerte exakt auf den gesamten Nachlass `nachlassCent`, und
    das beschenkte Kind muss niemals etwas herausgeben (§ 755 Abs 2 Satz 2). -/
theorem anrechnung_gesetzlich_summe_gleich_nachlass (nachlass geschenk : Nat) (aktiv : Bool) :
    let r := rechneGesetzlichZweiKinder nachlass geschenk aktiv
    r.auszahlungKind1Cent + r.auszahlungKind2Cent = nachlass ∧
    r.herausgabeKind1Cent = 0 := by
  unfold rechneGesetzlichZweiKinder
  cases aktiv
  · simp; omega
  · by_cases h : geschenk ≤ nachlass
    · simp only [Bool.not_true, Bool.false_eq_true, ite_false, h, ite_true]
      exact ⟨by omega, trivial⟩
    · simp only [Bool.not_true, Bool.false_eq_true, ite_false, h, ite_false]
      exact ⟨by omega, trivial⟩

/-- Rechtsprechungssatz (OGH RS0012960, `ECLI:AT:OGH0002:1992:RS0012960`):
    Ist der Nachlass zum Todeszeitpunkt mit 40 000 € überschuldet und betrug die hinzurechenbare
    Schenkung 100 000 €, wird die Überschuldung abgezogen → Bemessungsgrundlage nur 60 000 €
    (Pflichtteil bei Quote `1/4` = 15 000 € statt 25 000 €). -/
theorem ueberschuldung_abzug_von_schenkung :
    let r := rechnePflichtteilMitSchenkung 0 4000000 10000000 0 Quote.viertel
    r.bemessungsgrundlageCent = 6000000 ∧
    r.geldpflichtteilCent = 1500000 ∧
    r.haftungGeschenknehmer789Cent = 1500000 := by
  decide

/-- Hauptsatz 3 (Kontrast § 755 Abs 2 Satz 2 vs. § 789 Abs 1 ABGB bei Überempfang):
    Hat eine Mutter ihr Haus (400 000 €) schon vor 15 Jahren an Sohn 1 verschenkt und sind beim Tod
    nur noch 20 000 € im Nachlass:
    * Bei gesetzlicher Erbfolge (§ 755 Abs 2 Satz 2): Sohn 2 erhält die 20 000 €, Sohn 1 gibt **0 €**
      heraus.
    * Im Pflichtteilsrecht (§ 789 Abs 1): Pflichtteil von Sohn 2 beträgt `1/4 * 420 000 = 105 000 €`,
      sodass Sohn 1 persönlich auf den Fehlbetrag von **85 000 €** haftet! -/
theorem ueberempfang_gesetzlich_vs_pflichtteil :
    let g := rechneGesetzlichZweiKinder 2000000 40000000 true
    let p := rechnePflichtteilMitSchenkung 2000000 0 40000000 0 Quote.viertel
    g.auszahlungKind1Cent = 0 ∧
    g.auszahlungKind2Cent = 2000000 ∧
    g.herausgabeKind1Cent = 0 ∧
    p.erhoehterPflichtteilCent = 10500000 ∧
    p.ausNachlassCent = 2000000 ∧
    p.haftungGeschenknehmer789Cent = 8500000 := by
  decide

end AustrianLawLean.ABGB.Schenkungsanrechnung
