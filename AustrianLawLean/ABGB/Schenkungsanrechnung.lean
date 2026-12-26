import AustrianLawLean.ABGB.Erbrecht
import AustrianLawLean.Grundlagen.Datum

/-!
# Hinzu- und Anrechnung von Schenkungen im Erbrecht (§§ 509, 551, 752–755, 758, 781–785, 787–791 ABGB)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (i. d. F. des ErbRÄG 2015).
* § 509 (`NOR12018236`): Begriff der Fruchtnießung (Fruchtgenussrecht)
* § 551 (`NOR40172833`): Erb- und Pflichtteilsverzicht (Zweifelsregel in Abs 2)
* §§ 752 (`NOR40193075`), 753 (`NOR40173047`), 754 (`NOR40173048`), 755 (`NOR40173049`):
  Anrechnung beim Erbteil (gewillkürte und gesetzliche Erbfolge der Kinder, VPI-Aufwertung,
  Rechenmethode, keine Herausgabepflicht im Rahmen der Erbteilung)
* § 758 Abs 1 und 3 (`NOR40193076`): Voraussetzungen der Pflichtteilsberechtigung (kein Verzicht,
  keine Enterbung) und Pflichtteilsberechtigung auch bei gesetzlichem Erbrecht
* §§ 781 (`NOR40172995`), 782 (`NOR40172996`), 783 (`NOR40172997`), 784 (`NOR40172998`),
  785 (`NOR40172999`), 787 (`NOR40173001`), 788 (`NOR40173002`), 789 (`NOR40173003`),
  790 (`NOR40173004`), 791 (`NOR40173005`):
  Hinzu- und Anrechnung von Schenkungen im Pflichtteilsrecht, Zweijahresfrist bei Dritten,
  unbefristete Hinzurechnung bei Pflichtteilsberechtigten, Ausnahmen, Erlass, Rechenmethode,
  VPI-Bewertung, Sachhaftung des Geschenknehmers (§ 789 Abs 3), unredlicher Verlust (§ 790 Abs 1)
  und Haftungsbeschränkung pflichtteilsberechtigter Geschenknehmer (§ 791 Abs 1)

Zitate (gekürzt, vollständiger Wortlaut im RIS):
* **ABGB § 509:** „Die Fruchtnießung ist das Recht, eine fremde Sache, mit Schonung der Substanz,
  ohne alle Einschränkung zu genießen.“
* **ABGB § 551:** „(1) Wer über sein Erbrecht gültig verfügen kann, kann auch durch Vertrag mit dem
  Verstorbenen im Voraus darauf verzichten. Der Vertrag bedarf zu seiner Gültigkeit der Aufnahme
  eines Notariatsakts oder der Beurkundung durch gerichtliches Protokoll; die Aufhebung des Vertrags
  bedarf der Schriftform. (2) Soweit nichts anderes vereinbart ist, erstreckt sich ein solcher
  Verzicht auch auf den Pflichtteil und auf die Nachkommen.“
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
* **ABGB § 758 Abs 3:** „Eine in ihrem Pflichtteil verkürzte Person kann sich auch dann auf ihre
  Pflichtteilsberechtigung stützen, wenn ihr ein Erbrecht aus einem Erbvertrag, einem letzten Willen
  oder dem Gesetz gebührt.“
* **ABGB § 781 Abs 2 Z 6:** „Als Schenkung in diesem Sinn gelten auch […] 6. jede andere Leistung,
  die nach ihrem wirtschaftlichen Gehalt einem unentgeltlichen Rechtsgeschäft unter Lebenden
  gleichkommt.“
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
* **ABGB § 789 Abs 1 Satz 1, Abs 2 und Abs 3:** „Wenn bei Bestimmung der Pflichtteile Schenkungen
  hinzu- oder angerechnet werden, die Verlassenschaft aber zur Deckung der Pflichtteile nicht
  ausreicht, kann der verkürzte Pflichtteilsberechtigte vom Geschenknehmer die Zahlung des
  Fehlbetrags verlangen.“ Abs 2: „Mehrere Geschenknehmer haften für den Ausfall am Pflichtteil
  anteilig im Verhältnis des Wertes ihrer Geschenke.“ Abs 3: „Bezahlt der Geschenknehmer den
  Fehlbetrag oder den Anteil, für den er nach Abs. 2 einzustehen hat, nicht, so haftet er nur mit
  der zugewendeten Sache.“
* **ABGB § 790 Abs 1:** „Besitzt der Geschenknehmer die zugewendete Sache oder ihren Wert nicht mehr
  oder hat sich ihr Wert vermindert, so haftet er mit seinem gesamten Vermögen, wenn er diesen
  Verlust unredlich zugelassen hat.“
* **ABGB § 791 Abs 1:** „Ein pflichtteilsberechtigter Geschenknehmer (§ 758) haftet einem anderen
  verkürzten Pflichtteilsberechtigten nur insoweit, als er infolge der Schenkung mehr als den ihm bei
  Berücksichtigung der hinzuzurechnenden Schenkungen gebührenden Pflichtteil erhalten hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0133335** (`2Ob195/19v; 2Ob171/20s; 2Ob106/20g; 2Ob166/20f; 2Ob79/24t`, 28. Mai 2024,
  `ECLI:AT:OGH0002:2020:RS0133335`, Normen: `ABGB §782; ABGB §783`): Eine Schenkung ist nach
  § 783 Abs 1 Satz 1 ABGB **nur dann unbefristet** hinzuzurechnen, wenn der Beschenkte **sowohl im
  Zeitpunkt der Schenkung als auch im Zeitpunkt des Todes** des Erblassers zum Kreis der
  Pflichtteilsberechtigten gehörte (`unbefristet_nur_bei_beiden_zeitpunkten_rs0133335`; ein
  typisches Anwendungsbeispiel ist ein erst nach der Schenkung geheirateter Ehepartner).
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
* **OGH RS0143694** (`2Ob162/25z`, 20. Jänner 2026, `ECLI:AT:OGH0002:2026:RS0143694`, Normen: `ABGB §781; ABGB §788`): »Eine Hinzurechnung des einem Dritten vom Erblasser eingeräumten
  Nutzungsrechts an einer hinzuzurechnenden (oder ohnehin in der Verlassenschaft verbliebenen)
  Liegenschaft findet im Hinblick auf den der Lebenszeit des Erblassers entsprechenden Zeitraum
  nicht statt.« (Hinweis zur Wortlauttreue: Der Rechtssatz spricht von einem „Dritten“; die
  Übertragung auf ein pflichtteilsberechtigtes Kind wie Sohn 1 in
  `fruchtgenuss_lebenszeit_nicht_hinzuzurechnen_rs0143694` ist eine naheliegende **Anwendung**.)
* **OGH RS0133516** (`2Ob124/20d; 2Ob119/20v; 2Ob49/22b; 2Ob162/25z`, 20. Jänner 2026,
  `ECLI:AT:OGH0002:2021:RS0133516`, Normen: `ABGB §781; ABGB §788`): Nutzungsrechte Dritter an
  einer geschenkten Liegenschaft sind bei der Hinzurechnung nur insoweit zu berücksichtigen, als
  sie beim Tod des Erblassers noch bestehen; sind sie bis dahin erloschen, bleiben sie ohne
  Einfluss, sonst ist der nach der wahrscheinlichen Restnutzungsdauer ermittelte Wert abzuziehen.
* **OGH RS0133551** (`2Ob110/20w; 2Ob194/21z; 2Ob184/22f`, 13. Dezember 2022,
  `ECLI:AT:OGH0002:2021:RS0133551`, Norm: `ABGB §781 Abs2 Z6`): § 781 Abs 2 Z 6 ABGB führt zu einem
  weiten, wirtschaftlich geprägten Schenkungsbegriff für unentgeltliche Leistungen ohne
  (nennenswerte) Gegenleistung. (Hinweis: Dass ein über den Tod hinaus fortbestehendes
  Fruchtgenussrecht mit dem kapitalisierten Restwert als Schenkung an Sohn 1 hinzuzurechnen ist,
  ist eine **Folgerung** aus diesem weiten Schenkungsbegriff iVm § 783 und RS0133516, kein
  wörtliches Zitat aus RS0133551.)

## Befunde

* **Für Kinder (Pflichtteilsberechtigte) gibt es keine Jahresfrist `N` (`kind_schenkung_immer_unbefristet`):**
  Schenkt eine Mutter ihrem Sohn 100 000 €, wird diese Schenkung nach § 783 ABGB (und bei
  gesetzlicher Erbfolge auf Verlangen des anderen Kindes nach § 753 ABGB) **zeitlich unbegrenzt**
  berücksichtigt — egal ob `N = 1`, `N = 5`, `N = 20` oder `N = 50` Jahre vor dem Tod! Die Anzahl
  der Jahre `N` wirkt sich bei einem Kind nur mittelbar über die **VPI-Aufwertung** (§ 755 Abs 1,
  § 788 ABGB) aus.
* **Die 2-Jahres-Frist (`N ≤ 2`) gilt nur für Nicht-Pflichtteilsberechtigte (§ 782 ABGB):**
  Erst bei Schenkungen an Dritte (z. B. Freunde, Vereine, Lebensgefährten — oder als
  Anwendungsbeispiel von OGH RS0133335 auch an einen späteren Ehepartner *vor* der Eheschließung)
  trennt die Zweijahresfrist ab Vermögensopfer zwischen hinzurechnungspflichtig und verfristet.
* **§ 755 Abs 2 Satz 2 („keine Herausgabe“) schützt den Beschenkten bei voller Pflichtteilsberechtigung
  NICHT vor dem Pflichtteil (`gesetzlicher_erbe_bekommt_maximum_aus_erbteilung_und_pflichtteil`,
  Gegenfall `pflichtteilsverzicht_schuetzt_beschenkten_755`):** Übersteigt das Geschenk den Nachlass
  (z. B. 400 000-€-Haus vorab an Sohn 1, nur noch 20 000 € Nachlass), schließt § 755 Abs 2 Satz 2
  zwar eine Herausgabe *im Rahmen der Erbteilung* aus (Sohn 2 erhält aus dem Nachlass 20 000 €).
  Ist Sohn 2 voll pflichtteilsberechtigt (`ErbenStatusKind2.berechtigt`), kann er sich nach
  **§ 758 Abs 3 ABGB** auch als gesetzlicher Erbe auf seinen Pflichtteil (105 000 €) stützen und
  von Sohn 1 den Fehlbetrag von **85 000 €** nach §§ 783, 789 verlangen — dasselbe Ergebnis wie bei
  Beschränkung auf den Pflichtteil durch Testament! Im Normalfall haftet Sohn 1 dabei aber **nur mit
  der zugewendeten Sache** (§ 789 Abs 3), nicht mit seinem gesamten Vermögen (das erst bei
  unredlichem Verlust nach § 790 Abs 1), und höchstens mit dem Überschuss über seinen eigenen
  Pflichtteil (§ 791 Abs 1, `haftung_791_begrenzt_auf_ueberschuss`). Hat Sohn 2 hingegen auf seinen
  Pflichtteil verzichtet (§ 551 ABGB, `.pflichtteilsverzicht`), bleibt ihm nur sein gesetzlicher
  Erbteil (20 000 €) und Sohn 1 zahlt **0 €**; bei einem Erbverzicht (§ 551 Abs 2, `.erbverzicht`)
  entfallen im Zweifel sowohl Erbteil als auch Pflichtteil (**0 €**).
* **Unentgeltlicher Fruchtgenuss an Sohn 1 (`fruchtgenuss_lebenszeit_nicht_hinzuzurechnen_rs0143694`):**
  Überlässt die Mutter Sohn 1 das Haus unentgeltlich zum vollen Fruchtgenuss (§ 509 ABGB, samt
  Vermietung), sind zwei Zeiträume zu trennen:
  1. **Mieteinnahmen zu Lebzeiten der Mutter:** In Anwendung von **OGH RS0143694** (`2Ob162/25z`,
     20. Jänner 2026; der Rechtssatz betrifft wörtlich ein Nutzungsrecht „eines Dritten“) werden
     sie **nicht** hinzugerechnet.
  2. **Fortbestand über den Tod der Mutter hinaus:** Endet der Fruchtgenuss mit dem Tod, fällt das
     Haus unbelastet in die Verlassenschaft (keine Hinzurechnung). Läuft er darüber hinaus (z. B.
     lebenslanger Fruchtgenuss des Sohnes 1 im Grundbuch), mindert der kapitalisierte Wert der
     Restnutzungsdauer ab dem Tod zwar den Verkehrswert des Hauses im Nachlass (Anwendung von OGH
     RS0133516), ist aber als Folgerung aus dem weiten Schenkungsbegriff des § 781 Abs 2 Z 6 ABGB
     (OGH RS0133551) iVm § 783 ABGB in gleicher Höhe hinzuzurechnen und auf Sohn 1 anzurechnen —
     sodass Sohn 2 seinen Pflichtteil wieder vom **vollen unbelasteten Hauswert** erhält.

## Nicht modelliert

* Schenkungen auf den Todesfall (§ 956 ABGB, OGH RS0103393) sowie Ausstattungsanspruch nach § 1220
  ABGB (§ 789 Abs 1 Satz 2).
* Ausfallshaftung zwischen mehreren Geschenknehmern, wenn ein Geschenknehmer wegen § 791 ausfällt,
  Stundung des Fehlbetrags (§ 790 Abs 2 iVm §§ 766–768 ABGB) sowie hypothetische
  Haftungsfreistellung nach § 791 Abs 2–3 ABGB.
* Versicherungsmathematische Kapitalisierung der Restnutzungsdauer eines Fruchtgenussrechts
  (als Parameter `wertRestnutzungsdauerAbTodCent` geführt) und Anerbenrecht (OGH RS0143715).
* Erbausschlagung (§ 805 ABGB) und Enterbung (§ 770 ABGB — modelliert in `ABGB/Erbunwuerdigkeit.lean`)
  sowie Formvorschriften im Detail für Aufhebungsverträge (§ 551 Abs 1, § 752 Satz 2, § 785 Satz 3)
  — als Parameter geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 509, 551, 752–755, 758, 781–785, 787–791 ABGB, OGH RS0133335, RS0133712, RS0133711, RS0135236, RS0012960, RS0143694, RS0133516, RS0133551 | `kind_schenkung_immer_unbefristet`, `gesetzlicher_erbe_bekommt_maximum_aus_erbteilung_und_pflichtteil`, `pflichtteilsverzicht_schuetzt_beschenkten_755`, `haftung_791_begrenzt_auf_ueberschuss`, `fruchtgenuss_lebenszeit_nicht_hinzuzurechnen_rs0143694`

namespace AustrianLawLean.ABGB.Schenkungsanrechnung

open ABGB.Erbrecht
open AustrianLawLean.Grundlagen (Datum)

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
    RS0135236).
    „in den letzten beiden Jahren“ vor dem Tod ist ein Zeitraum, gerechnet auf den Tag (bis zum Ablauf des
    zweiten Jahrestags des Übergangs, § 902 Abs 2 ABGB); ein freier Tag verschiebt nichts. -/
structure VermoegensopferLage where
  /-- Tag des endgültigen, unwiderruflichen Übergangs der Rechtszuständigkeit (OGH RS0133712). Ist noch nichts
      übergegangen, gilt `vermoegensopferAufgeschoben`. Ein bloß vorbehaltenes *Fruchtgenussrecht* hindert seit dem
      ErbRÄG 2015 das Vermögensopfer nicht mehr (OGH RS0133711). -/
  uebergang : Datum
  /-- Todestag des Geschenkgebers. -/
  tod : Datum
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
  /-- § 782 Abs 1: Schenkung an Nicht-Pflichtteilsberechtigten liegt mehr als 2 Jahre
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
    else if s.opfer.vermoegensopferAufgeschoben || Datum.le s.opfer.tod (Datum.plusJahre s.opfer.uebergang 2) then
      .hinzuzurechnenFristgerecht782
    else
      .verfristetUeberZweiJahre782

/-- Ist eine Schenkung nach `pruefeHinzurechnungPflichtteil` hinzuzurechnen? -/
def istHinzuzurechnen : HinzurechnungsBefund → Bool
  | .hinzuzurechnenUnbefristet783 => true
  | .hinzuzurechnenFristgerecht782 => true
  | _ => false

/-! ## Rechenmethoden: Erbteilung (§§ 753, 755) & Pflichtteil mit Haftung (§§ 758 Abs 3, 787, 789–791) -/

/-- Ergebnis der gesetzlichen Anrechnung bei zwei Kindern (§§ 753, 755 ABGB, kein Ehegatte) —
    isoliert für die **Erbteilung** selbst.
    Wichtiger Hinweis (§ 758 Abs 3 ABGB): Ein im Pflichtteil verkürzter gesetzlicher Erbe kann
    zusätzlich seinen Pflichtteilsanspruch samt Geschenknehmerhaftung (§§ 783, 789, 791 ABGB)
    geltend machen; siehe `rechneGesetzlichMitPflichtteilsschutz`. -/
structure GesetzlicheAnrechnungZweiKinder where
  /-- Auszahlung aus der Verlassenschaft an das beschenkte Kind 1 (nie negativ, § 755 Abs 2). -/
  auszahlungKind1Cent : Nat
  /-- Auszahlung aus der Verlassenschaft an das unbeschenkte Kind 2. -/
  auszahlungKind2Cent : Nat
  /-- Herausgabepflicht von Kind 1 **im Rahmen der Erbteilung** (§ 755 Abs 2 Satz 2: immer `0`;
      lässt Pflichtteilsergänzung nach § 758 Abs 3 iVm § 789 unberührt!). -/
  herausgabeAusErbteilungKind1Cent : Nat
  deriving DecidableEq, Repr

/-- Rechenmethode des § 755 ABGB bei gesetzlicher Erbfolge zweier Kinder (reiner Nachlass
    `nachlassCent`, aufgewertetes Geschenk `geschenkCent` an Kind 1):
    * Reicht der Nachlass (`geschenkCent ≤ nachlassCent`), erhält Kind 2 `(nachlass + geschenk)/2`
      und Kind 1 den Rest `nachlass - auszahlungKind2` (also `(nachlass - geschenk)/2`).
    * Bei Überempfang (`nachlassCent < geschenkCent`) erhält Kind 2 im Rahmen der Erbteilung den
      gesamten Nachlass, Kind 1 erhält `0` aus dem Nachlass und schuldet *aus § 755 Abs 2 Satz 2*
      keine Herausgabe — wohl aber ggf. Pflichtteilsergänzung nach § 758 Abs 3 iVm §§ 783, 789! -/
def rechneGesetzlichZweiKinder (nachlassCent geschenkCent : Nat) (anrechnungAktiv : Bool) :
    GesetzlicheAnrechnungZweiKinder :=
  if !anrechnungAktiv then
    { auszahlungKind1Cent := nachlassCent / 2,
      auszahlungKind2Cent := nachlassCent - nachlassCent / 2,
      herausgabeAusErbteilungKind1Cent := 0 }
  else if geschenkCent ≤ nachlassCent then
    let kind2 := (nachlassCent + geschenkCent) / 2
    { auszahlungKind1Cent := nachlassCent - kind2,
      auszahlungKind2Cent := kind2,
      herausgabeAusErbteilungKind1Cent := 0 }
  else
    { auszahlungKind1Cent := 0,
      auszahlungKind2Cent := nachlassCent,
      herausgabeAusErbteilungKind1Cent := 0 }

/-- Haftungsumfang des Geschenknehmers nach § 789 Abs 3 vs. § 790 Abs 1 ABGB. -/
inductive GeschenknehmerHaftungsart where
  /-- Kein Fehlbetrag → keine Haftung des Geschenknehmers. -/
  | keineHaftung
  /-- § 789 Abs 3 ABGB (Normalfall): Zahlt der Geschenknehmer den Fehlbetrag nicht, haftet er
      **nur mit der zugewendeten Sache** (Sachhaftung, nicht mit dem gesamten Vermögen). -/
  | sachhaftungMitGeschenk789Abs3
  /-- § 790 Abs 1 ABGB (Ausnahme): Nur wenn der Geschenknehmer den Verlust oder die
      Wertminderung der Sache **unredlich zugelassen** hat, haftet er mit seinem gesamten Vermögen. -/
  | gesamtesVermoegenBeiUnredlichemVerlust790
  deriving DecidableEq, Repr

/-- Haftungsobergrenze eines **pflichtteilsberechtigten** Geschenknehmers nach § 791 Abs 1 ABGB:
    Er haftet einem anderen verkürzten Pflichtteilsberechtigten nur insoweit, als er infolge der
    Schenkung (`geschenkAnIhnCent`) mehr als den ihm bei Berücksichtigung aller hinzuzurechnenden
    Schenkungen (`bemessungGesamtCent`) gebührenden eigenen Pflichtteil erhalten hat. -/
def haftungsobergrenze791Cent (geschenkAnIhnCent bemessungGesamtCent : Nat)
    (quoteGeschenknehmer : Option Quote) : Nat :=
  match quoteGeschenknehmer with
  | none => geschenkAnIhnCent
  | some qG => geschenkAnIhnCent - qG.centAnteil bemessungGesamtCent

/-- Ergebnis der pflichtteilsrechtlichen Berechnung nach §§ 787, 789, 790, 791 ABGB und OGH
    RS0012960. -/
structure PflichtteilMitSchenkung where
  /-- Bereinigte Bemessungsgrundlage in Cent (Nachlass + hinzurechnungspflichtige Schenkungen,
      abzüglich allfälliger Überschuldung des Nachlasses nach OGH RS0012960). -/
  bemessungsgrundlageCent : Nat
  /-- Erhöhter Pflichtteil vor Abzug eigener Geschenke (§ 787 Abs 1 ABGB). -/
  erhoehterPflichtteilCent : Nat
  /-- Verbleibender Geldpflichtteil nach Abzug eigener anrechnungspflichtiger Geschenke
      (§ 787 Abs 2 ABGB). -/
  geldpflichtteilCent : Nat
  /-- Aus dem vorhandenen Nachlass deckbarer Teil. -/
  ausNachlassCent : Nat
  /-- Fehlbetrag, für den der Geschenknehmer nach §§ 789, 791 Abs 1 ABGB einsteht. -/
  haftungGeschenknehmer789Cent : Nat
  /-- Haftungsart nach § 789 Abs 3 (Sachhaftung) vs. § 790 Abs 1 (gesamtes Vermögen). -/
  haftungsart : GeschenknehmerHaftungsart
  deriving DecidableEq, Repr

/-- Rechenmethode nach §§ 787, 789 (inkl. anteiliger Haftung nach Abs 2), 790, 791 ABGB samt OGH
    RS0012960:
    * `reinerNachlassCent` und `ueberschuldungCent` (Abzug nach OGH RS0012960).
    * `hinzurechenbaresGeschenkCent`: Summe aller hinzuzurechnenden Schenkungen (im Ein-Schenkungs-
      Fall zugleich der Wert der Sache des in Anspruch genommenen Geschenknehmers).
    * `eigenesAnzurechnendesGeschenkCent`: Abzug nach § 787 Abs 2 ABGB.
    * `pflichtteilsQuote`: Quote des Anspruchstellers (z. B. `1/4` bei zwei Kindern ohne Ehegatte).
    * `quoteGeschenknehmer791`: Pflichtteilsquote des in Anspruch genommenen Geschenknehmers nach
      § 791 Abs 1 ABGB (`none` bei nicht pflichtteilsberechtigtem Dritten).
    * `geschenkAnDiesenCent`: Wert des konkret an *diesen* Geschenknehmer geflossenen Geschenks
      (Standard im Ein-Schenkungs-Fall: `hinzurechenbaresGeschenkCent`; bei mehreren
      Geschenknehmern wird der anteilige Fehlbetrag nach § 789 Abs 2 im Verhältnis
      `geschenkAnDiesenCent / hinzurechenbaresGeschenkCent` berechnet).
    * `unredlicherVerlust790`: Hat der Geschenknehmer den Verlust/die Wertminderung der Sache
      unredlich zugelassen (§ 790 Abs 1 ABGB)? -/
def rechnePflichtteilMitSchenkung (reinerNachlassCent ueberschuldungCent : Nat)
    (hinzurechenbaresGeschenkCent eigenesAnzurechnendesGeschenkCent : Nat)
    (pflichtteilsQuote : Quote)
    (quoteGeschenknehmer791 : Option Quote := none)
    (geschenkAnDiesenCent : Nat := hinzurechenbaresGeschenkCent)
    (unredlicherVerlust790 : Bool := false) : PflichtteilMitSchenkung :=
  -- OGH RS0012960: Überschuldung des Nachlasses wird vom Wert der Schenkung abgezogen
  let geschenkNetto := hinzurechenbaresGeschenkCent - ueberschuldungCent
  let bemessung := reinerNachlassCent + geschenkNetto
  let erhoeht := pflichtteilsQuote.centAnteil bemessung
  let verbleibend := erhoeht - eigenesAnzurechnendesGeschenkCent
  let ausNachlass := min reinerNachlassCent verbleibend
  let fehlbetrag := verbleibend - ausNachlass
  -- § 789 Abs 2 ABGB: mehrere Geschenknehmer haften anteilig im Verhältnis des Wertes ihrer Geschenke
  let anteilFehlbetrag :=
    if hinzurechenbaresGeschenkCent == 0 || geschenkAnDiesenCent == hinzurechenbaresGeschenkCent then
      fehlbetrag
    else
      (fehlbetrag * geschenkAnDiesenCent) / hinzurechenbaresGeschenkCent
  -- § 789 Abs 3 + § 791 Abs 1: Kappung durch Sachwert bzw. Überschuss über eigenen Pflichtteil
  let obergrenze := haftungsobergrenze791Cent geschenkAnDiesenCent bemessung quoteGeschenknehmer791
  let haftung := min anteilFehlbetrag obergrenze
  let art : GeschenknehmerHaftungsart :=
    if haftung == 0 then .keineHaftung
    else if unredlicherVerlust790 then .gesamtesVermoegenBeiUnredlichemVerlust790
    else .sachhaftungMitGeschenk789Abs3
  { bemessungsgrundlageCent := bemessung,
    erhoehterPflichtteilCent := erhoeht,
    geldpflichtteilCent := verbleibend,
    ausNachlassCent := ausNachlass,
    haftungGeschenknehmer789Cent := haftung,
    haftungsart := art }

/-- Erbrechtlicher Status von Kind 2 (§§ 551, 758 Abs 1 & 3, 776 ABGB; ohne Erbausschlagung nach
    § 805 und ohne Enterbung nach § 770): legt ausdrücklich fest, ob Kind 2 bei gesetzlicher
    Erbfolge über Erbrecht und (vollen oder geminderten) Pflichtteil verfügt. -/
inductive ErbenStatusKind2 where
  /-- Volles gesetzliches Erbrecht und volle Pflichtteilsberechtigung (§ 758 Abs 1 und 3 ABGB). -/
  | berechtigt
  /-- Reiner Pflichtteilsverzicht (§ 551 ABGB): gesetzliches Erbrecht (§ 755) bleibt bestehen,
      Pflichtteilsberechtigung (§ 758 Abs 1) entfällt → keine Ergänzung nach §§ 758 Abs 3, 789. -/
  | pflichtteilsverzicht
  /-- Erbverzicht (§ 551 Abs 2 ABGB, Zweifelsregel): erstreckt sich mangels anderer Abrede auch
      auf den Pflichtteil → weder gesetzlicher Erbteil noch Pflichtteil. -/
  | erbverzicht
  /-- Gesetzliches Erbrecht besteht, der Pflichtteil wurde aber nach § 776 ABGB wirksam auf die
      Hälfte gemindert (Quote `1/8` statt `1/4`). -/
  | gemindert776
  deriving DecidableEq, Repr

/-- Gesamtergebnis für Kind 2 bei **gesetzlicher Erbfolge zweier Kinder (ohne Ehegatte)** unter
    Einbeziehung von **§ 551, § 758 Abs 1 und 3 sowie § 776 ABGB**: Nur wenn Kind 2
    pflichtteilsberechtigt ist (`.berechtigt` oder `.gemindert776`), kann es sich nach § 758 Abs 3
    auf seinen Pflichtteil stützen und den Fehlbetrag nach §§ 789, 791 ABGB von Kind 1 fordern.
    Bei einem Pflichtteilsverzicht (`.pflichtteilsverzicht`) bleibt es beim bloßen Erbteil nach
    § 755 (ohne Herausgabepflicht von Kind 1 nach § 755 Abs 2 Satz 2); bei einem Erbverzicht
    (`.erbverzicht`, § 551 Abs 2) entfallen im Zweifel Erbteil und Pflichtteil. -/
structure ErgebnisGesetzlicherErbeMitPflichtteil where
  /-- Auszahlung an Kind 2 aus der Erbteilung (§ 755 ABGB). -/
  ausErbteilung755Cent : Nat
  /-- Herausgabe von Kind 1 allein aus der Erbteilung (§ 755 Abs 2 Satz 2: stets `0`). -/
  herausgabeAusErbteilung755Cent : Nat
  /-- Zusätzliche Pflichtteilsergänzung aus der Verlassenschaft nach § 758 Abs 3 (relevant, wenn
      die Erbteilungsanrechnung nach § 753 erlassen wurde, die Verlassenschaft aber noch Mittel hat). -/
  pflichtteilsergaenzungAusNachlassCent : Nat
  /-- Pflichtteilsergänzung von Kind 1 als Geschenknehmer nach § 758 Abs 3 iVm §§ 783, 789, 791 ABGB. -/
  pflichtteilsergaenzung758Abs3Cent : Nat
  /-- Effektiver Gesamtanspruch von Kind 2 (Erbteilung + allfällige Pflichtteilsergänzung). -/
  effektivGesamtKind2Cent : Nat
  /-- Haftungsart von Kind 1 für die Geschenknehmerhaftung (§ 789 Abs 3 vs. § 790 Abs 1). -/
  haftungsartKind1 : GeschenknehmerHaftungsart
  deriving DecidableEq, Repr

/-- Kombiniert § 755 ABGB (gesetzliche Erbteilung) mit §§ 551, 758 Abs 1 & 3, 776, 783, 787,
    789–791 ABGB für zwei Kinder ohne Ehegatte (gesetzliche Erbquote je `1/2`, voller Pflichtteil
    `1/4`, geminderter Pflichtteil `1/8`) in Abhängigkeit von `status : ErbenStatusKind2`. -/
def rechneGesetzlichMitPflichtteilsschutz (nachlassCent geschenkCent : Nat)
    (anrechnung753Aktiv unredlicherVerlust790 : Bool)
    (status : ErbenStatusKind2) : ErgebnisGesetzlicherErbeMitPflichtteil :=
  match status with
  | .erbverzicht =>
    { ausErbteilung755Cent := 0,
      herausgabeAusErbteilung755Cent := 0,
      pflichtteilsergaenzungAusNachlassCent := 0,
      pflichtteilsergaenzung758Abs3Cent := 0,
      effektivGesamtKind2Cent := 0,
      haftungsartKind1 := .keineHaftung }
  | .pflichtteilsverzicht =>
    let g := rechneGesetzlichZweiKinder nachlassCent geschenkCent anrechnung753Aktiv
    { ausErbteilung755Cent := g.auszahlungKind2Cent,
      herausgabeAusErbteilung755Cent := g.herausgabeAusErbteilungKind1Cent,
      pflichtteilsergaenzungAusNachlassCent := 0,
      pflichtteilsergaenzung758Abs3Cent := 0,
      effektivGesamtKind2Cent := g.auszahlungKind2Cent,
      haftungsartKind1 := .keineHaftung }
  | .berechtigt =>
    let g := rechneGesetzlichZweiKinder nachlassCent geschenkCent anrechnung753Aktiv
    let p := rechnePflichtteilMitSchenkung nachlassCent 0 geschenkCent 0 Quote.viertel
      (some Quote.viertel) geschenkCent unredlicherVerlust790
    let ausNachlassErgaenzung := p.ausNachlassCent - g.auszahlungKind2Cent
    let verkuerzungNachNachlass := p.geldpflichtteilCent - (g.auszahlungKind2Cent + ausNachlassErgaenzung)
    let ergaenzung789 := min verkuerzungNachNachlass p.haftungGeschenknehmer789Cent
    let art : GeschenknehmerHaftungsart :=
      if ergaenzung789 == 0 then .keineHaftung
      else if unredlicherVerlust790 then .gesamtesVermoegenBeiUnredlichemVerlust790
      else .sachhaftungMitGeschenk789Abs3
    { ausErbteilung755Cent := g.auszahlungKind2Cent,
      herausgabeAusErbteilung755Cent := g.herausgabeAusErbteilungKind1Cent,
      pflichtteilsergaenzungAusNachlassCent := ausNachlassErgaenzung,
      pflichtteilsergaenzung758Abs3Cent := ergaenzung789,
      effektivGesamtKind2Cent := g.auszahlungKind2Cent + ausNachlassErgaenzung + ergaenzung789,
      haftungsartKind1 := art }
  | .gemindert776 =>
    let g := rechneGesetzlichZweiKinder nachlassCent geschenkCent anrechnung753Aktiv
    let qAchtel : Quote := { zaehler := 1, nenner := 8, nenner_pos := by decide }
    let p := rechnePflichtteilMitSchenkung nachlassCent 0 geschenkCent 0 qAchtel
      (some Quote.viertel) geschenkCent unredlicherVerlust790
    let ausNachlassErgaenzung := p.ausNachlassCent - g.auszahlungKind2Cent
    let verkuerzungNachNachlass := p.geldpflichtteilCent - (g.auszahlungKind2Cent + ausNachlassErgaenzung)
    let ergaenzung789 := min verkuerzungNachNachlass p.haftungGeschenknehmer789Cent
    let art : GeschenknehmerHaftungsart :=
      if ergaenzung789 == 0 then .keineHaftung
      else if unredlicherVerlust790 then .gesamtesVermoegenBeiUnredlichemVerlust790
      else .sachhaftungMitGeschenk789Abs3
    { ausErbteilung755Cent := g.auszahlungKind2Cent,
      herausgabeAusErbteilung755Cent := g.herausgabeAusErbteilungKind1Cent,
      pflichtteilsergaenzungAusNachlassCent := ausNachlassErgaenzung,
      pflichtteilsergaenzung758Abs3Cent := ergaenzung789,
      effektivGesamtKind2Cent := g.auszahlungKind2Cent + ausNachlassErgaenzung + ergaenzung789,
      haftungsartKind1 := art }

/-! ## Unentgeltliche Einräumung eines Fruchtgenussrechts (§ 509, § 781 ABGB + OGH RS0143694, RS0133516) -/

/-- Sachverhalt: Eine Eigentümerin (Mutter) räumt ihrem Kind (Sohn 1) unentgeltlich den vollen
    Fruchtgenuss (§ 509 ABGB — inkl. Vermietung und Ziehung der Mieteinnahmen) an ihrem Haus samt
    Grundstück ein; das Eigentum am Haus verbleibt bei der Mutter (fällt also beim Tod in die
    Verlassenschaft). -/
structure FruchtgenussUeberlassung where
  /-- Verkehrswert des unbelasteten Hauses samt Grundstück beim Tod der Mutter in Cent. -/
  hausWertUnbelastetCent : Nat
  /-- Netto-Mieteinnahmen, die Sohn 1 *während der Lebenszeit der Mutter* gezogen hat, in Cent. -/
  mieteinnahmenZuLebzeitenCent : Nat
  /-- Besteht das Fruchtgenussrecht über den Tod der Mutter hinaus fort (z. B. auf Lebenszeit von
      Sohn 1 im Grundbuch eingetragen)? Falls `false`, erlischt es mit dem Tod der Mutter. -/
  bestehtUeberTodHinaus : Bool
  /-- Kapitalisierter Wert des ab dem Todestag verbleibenden Nutzungsrechts (wahrscheinliche
      Restnutzungsdauer ab Tod, OGH RS0133516) in Cent (nur relevant bei
      `bestehtUeberTodHinaus = true`). -/
  wertRestnutzungsdauerAbTodCent : Nat
  deriving DecidableEq, Repr

/-- Pflichtteilsrechtliche Bewertung einer unentgeltlichen Fruchtgenuss-Überlassung an Sohn 1
    nach §§ 509, 781 Abs 1 & Abs 2 Z 6, 783, 787 ABGB sowie **OGH RS0143694** (`2Ob162/25z`,
    20. Jänner 2026) und **OGH RS0133516** (`2Ob124/20d; …; 2Ob162/25z`). -/
structure FruchtgenussPflichtteilsErgebnis where
  /-- Hinzurechnung der zu Lebzeiten der Mutter gezogenen Mieteinnahmen (OGH RS0143694: stets `0`!). -/
  hinzurechnungLebenszeitMietenCent : Nat
  /-- Wert des (ggf. durch den fortbestehenden Fruchtgenuss belasteten) Hauses im Nachlass
      (OGH RS0133516). -/
  nachlasswertHausCent : Nat
  /-- Hinzurechnung und Anrechnung des über den Tod hinaus fortbestehenden Fruchtgenussrechts
      als unentgeltliche Zuwendung an Sohn 1 (§ 781 Abs 1 / Abs 2 Z 6, § 783 ABGB, OGH RS0133551). -/
  hinzurechnungRestnutzungAbTodCent : Nat
  /-- Gesamte Pflichtteils-Bemessungsgrundlage (`nachlasswertHausCent + hinzurechnungRestnutzungAbTodCent`). -/
  bemessungsgrundlageCent : Nat
  deriving DecidableEq, Repr

/-- Berechnet die pflichtteilsrechtlichen Folgen einer unentgeltlichen Fruchtgenuss-Überlassung
    an Sohn 1 nach OGH RS0143694 (`2Ob162/25z`), OGH RS0133516 und § 781 Abs 2 Z 6 ABGB:
    * **Zeitraum bis zum Tod der Mutter (Mieteinnahmen zu Lebzeiten):** Keine Hinzurechnung (`0`,
      OGH RS0143694).
    * **Erlischt der Fruchtgenuss mit dem Tod (`bestehtUeberTodHinaus = false`):** Keine
      Wertminderung des Hauses im Nachlass und keine Hinzurechnung (OGH RS0133516).
    * **Läuft der Fruchtgenuss nach dem Tod weiter (`bestehtUeberTodHinaus = true`):** Der
      kapitalisierte Wert der Restnutzungsdauer ab dem Tod mindert den Verkehrswert des Hauses im
      Nachlass (OGH RS0133516), wird aber als unentgeltliche Zuwendung an Sohn 1 (§ 781 Abs 1 /
      Abs 2 Z 6, § 783 ABGB) hinzugerechnet und auf Sohn 1 angerechnet (§ 787 Abs 2 ABGB). -/
def bewerteFruchtgenussFuerPflichtteil (f : FruchtgenussUeberlassung) :
    FruchtgenussPflichtteilsErgebnis :=
  let restWert :=
    if f.bestehtUeberTodHinaus then min f.hausWertUnbelastetCent f.wertRestnutzungsdauerAbTodCent
    else 0
  let nachlassHaus := f.hausWertUnbelastetCent - restWert
  { hinzurechnungLebenszeitMietenCent := 0,
    nachlasswertHausCent := nachlassHaus,
    hinzurechnungRestnutzungAbTodCent := restWert,
    bemessungsgrundlageCent := nachlassHaus + restWert }

/-! ## Hauptsätze und Rechtsprechungssätze -/

/-- Hauptsatz 1 (§ 783 Abs 1 ABGB, OGH RS0133335):
    Für eine reguläre Schenkung (ohne §-784-Ausnahme) an ein Kind (Sohn 1) spielt die Zeitdauer
    bis zum Tod für die Hinzurechnungspflicht zugunsten eines anderen Kindes (Sohn 2)
    **überhaupt keine Rolle** — sie ist für *jeden* Übergangstag und Todestag (1 Jahr, 5 Jahre,
    30 Jahre, …) unbefristet hinzuzurechnen, selbst wenn die Mutter Sohn 1 die Anrechnung nach
    § 785 ABGB erlassen hat! -/
theorem kind_schenkung_immer_unbefristet (uebergang tod : Datum) (aufgeschoben erlassen785 : Bool) :
    let s : SchenkungPflichtteil :=
      { empfaengerBeiSchenkungPflichtteilsberechtigt := true,
        empfaengerBeiTodPflichtteilsberechtigt := true,
        verlangenderDamalsBerechtigt782Abs2 := true,
        ausnahme784 := .keine,
        trotzAusnahmeVereinbart := false,
        opfer := ⟨uebergang, tod, aufgeschoben⟩,
        anrechnungErlassen785 := erlassen785 }
    pruefeHinzurechnungPflichtteil s false = .hinzuzurechnenUnbefristet783 := by
  simp [pruefeHinzurechnungPflichtteil]

/-- Rechtsprechungssatz (OGH RS0133335, `2Ob195/19v; …; 2Ob79/24t`,
    `ECLI:AT:OGH0002:2020:RS0133335`):
    War der Beschenkte im Zeitpunkt der Schenkung noch *nicht* pflichtteilsberechtigt (typisches
    Anwendungsbeispiel: ein erst später geheirateter Ehepartner), gilt § 783 Abs 1 nicht — liegt
    das Vermögensopfer mehr als zwei Jahre vor dem Tod zurück, ist die Schenkung nach § 782 Abs 1 verfristet. -/
theorem unbefristet_nur_bei_beiden_zeitpunkten_rs0133335 (uebergang tod : Datum)
    (h : Datum.le tod (Datum.plusJahre uebergang 2) = false) :
    let s : SchenkungPflichtteil :=
      { empfaengerBeiSchenkungPflichtteilsberechtigt := false,
        empfaengerBeiTodPflichtteilsberechtigt := true,
        verlangenderDamalsBerechtigt782Abs2 := true,
        ausnahme784 := .keine,
        trotzAusnahmeVereinbart := false,
        opfer := ⟨uebergang, tod, false⟩,
        anrechnungErlassen785 := false }
    pruefeHinzurechnungPflichtteil s false = .verfristetUeberZweiJahre782 := by
  simp [pruefeHinzurechnungPflichtteil, h]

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
        opfer := ⟨⟨2024, 3, 13⟩, ⟨2027, 3, 13⟩, false⟩,
        anrechnungErlassen785 := false }
    pruefeHinzurechnungPflichtteil basis false = .verfristetUeberZweiJahre782 ∧
    pruefeHinzurechnungPflichtteil { basis with opfer := ⟨⟨2025, 3, 13⟩, ⟨2027, 3, 13⟩, false⟩ } false =
      .hinzuzurechnenFristgerecht782 ∧
    pruefeHinzurechnungPflichtteil { basis with opfer := ⟨⟨2025, 3, 13⟩, ⟨2027, 3, 15⟩, false⟩ } false =
      .verfristetUeberZweiJahre782 ∧
    pruefeHinzurechnungPflichtteil { basis with opfer := ⟨⟨2017, 3, 13⟩, ⟨2027, 3, 13⟩, true⟩ } false =
      .hinzuzurechnenFristgerecht782 := by
  decide

/-- Hauptsatz 2 (§ 755 ABGB — Vollständige Nachlassverteilung in der Erbteilung):
    Bei gesetzlicher Erbfolge zweier Kinder summieren sich die Auszahlungen aus der Verlassenschaft
    für **alle** Nachlass- und Geschenkwerte exakt auf den gesamten Nachlass `nachlassCent`, und
    *im Rahmen der Erbteilung* (§ 755 Abs 2 Satz 2) fällt keine Herausgabepflicht an (vorbehaltlich
    einer Pflichtteilsergänzung nach § 758 Abs 3 iVm §§ 783, 789!). -/
theorem anrechnung_gesetzlich_summe_gleich_nachlass (nachlass geschenk : Nat) (aktiv : Bool) :
    let r := rechneGesetzlichZweiKinder nachlass geschenk aktiv
    r.auszahlungKind1Cent + r.auszahlungKind2Cent = nachlass ∧
    r.herausgabeAusErbteilungKind1Cent = 0 := by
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
    Schenkung 100 000 € (an einen nicht pflichtteilsberechtigten Dritten), wird die Überschuldung
    abgezogen → Bemessungsgrundlage nur 60 000 € (Pflichtteil bei Quote `1/4` = 15 000 € statt
    25 000 €, gedeckt durch Sachhaftung nach § 789 Abs 3). -/
theorem ueberschuldung_abzug_von_schenkung :
    let r := rechnePflichtteilMitSchenkung 0 4000000 10000000 0 Quote.viertel none 10000000 false
    r.bemessungsgrundlageCent = 6000000 ∧
    r.geldpflichtteilCent = 1500000 ∧
    r.haftungGeschenknehmer789Cent = 1500000 ∧
    r.haftungsart = .sachhaftungMitGeschenk789Abs3 := by
  decide

/-- Hauptsatz 3 (Verbindung § 755 Abs 2 Satz 2 + § 758 Abs 3 + §§ 783, 789, 790, 791 ABGB):
    **Voraussetzung:** Kind 2 ist voll pflichtteilsberechtigt (`ErbenStatusKind2.berechtigt` — also
    weder Pflichtteils- noch Erbverzicht nach § 551, keine Pflichtteilsminderung nach § 776, keine
    Enterbung nach § 770 und keine Ausschlagung).
    Dann erhält Kind 2 bei gesetzlicher Erbfolge zweier Kinder ohne Ehegatte für **alle** Nachlass-
    und Geschenkwerte effektiv exakt das **Maximum** aus seiner Erbteilung nach § 755 und seinem
    erhöhten Pflichtteil nach §§ 758 Abs 3, 783, 787! -/
theorem gesetzlicher_erbe_bekommt_maximum_aus_erbteilung_und_pflichtteil
    (nachlass geschenk : Nat) (anrechnung753 unredlich : Bool) :
    let e := rechneGesetzlichMitPflichtteilsschutz nachlass geschenk anrechnung753 unredlich .berechtigt
    let g := rechneGesetzlichZweiKinder nachlass geschenk anrechnung753
    let p := rechnePflichtteilMitSchenkung nachlass 0 geschenk 0 Quote.viertel
      (some Quote.viertel) geschenk unredlich
    e.effektivGesamtKind2Cent = max g.auszahlungKind2Cent p.geldpflichtteilCent := by
  dsimp only [rechneGesetzlichMitPflichtteilsschutz, rechneGesetzlichZweiKinder,
    rechnePflichtteilMitSchenkung, haftungsobergrenze791Cent, Quote.centAnteil, Quote.viertel]
  cases anrechnung753 <;> simp only [Bool.not_false, Bool.not_true, Bool.false_eq_true,
    beq_self_eq_true, Bool.or_true, ite_true, ite_false]
  · omega
  · by_cases h : geschenk ≤ nachlass <;> simp only [h, ite_true, ite_false] <;> omega

/-- Gegenfall zu Hauptsatz 3 (§ 551 iVm § 758 Abs 1 & § 755 Abs 2 Satz 2 ABGB):
    * Hat Kind 2 auf seinen **Pflichtteil verzichtet** (`.pflichtteilsverzicht`), bleibt ihm zwar
      das gesetzliche Erbrecht nach § 755, aber jede Pflichtteilsergänzung nach § 758 Abs 3 und
      § 789 entfällt — hier schützt § 755 Abs 2 Satz 2 Kind 1 für **alle** Nachlass- und
      Geschenkwerte tatsächlich vor jeder Herausgabe!
    * Hat Kind 2 einen **Erbverzicht** geleistet (`.erbverzicht`, § 551 Abs 2 Zweifelsregel),
      entfallen sowohl Erbteil als auch Pflichtteil (`0`). -/
theorem pflichtteilsverzicht_schuetzt_beschenkten_755
    (nachlass geschenk : Nat) (anrechnung753 unredlich : Bool) :
    let ePfv := rechneGesetzlichMitPflichtteilsschutz nachlass geschenk anrechnung753 unredlich
      .pflichtteilsverzicht
    let eEv := rechneGesetzlichMitPflichtteilsschutz nachlass geschenk anrechnung753 unredlich
      .erbverzicht
    let g := rechneGesetzlichZweiKinder nachlass geschenk anrechnung753
    ePfv.effektivGesamtKind2Cent = g.auszahlungKind2Cent ∧
    ePfv.pflichtteilsergaenzung758Abs3Cent = 0 ∧
    ePfv.haftungsartKind1 = .keineHaftung ∧
    eEv.effektivGesamtKind2Cent = 0 ∧
    eEv.haftungsartKind1 = .keineHaftung := by
  simp [rechneGesetzlichMitPflichtteilsschutz]

/-- Konkretes Rechenbeispiel zum Überempfang (Haus 400 000 € vorab an Sohn 1, Nachlass 20 000 €)
    über alle vier Status-Varianten von Sohn 2:
    * `.berechtigt`: § 755 Abs 2 Satz 2 schützt Sohn 1 **nicht** vor der Pflichtteilsergänzung von
      85 000 € nach § 758 Abs 3 iVm § 789 (insgesamt 105 000 €, genau wie bei Beschränkung auf den
      Pflichtteil durch Testament; Sachhaftung nach § 789 Abs 3, unbeschränkt erst bei unredlichem
      Verlust nach § 790 Abs 1).
    * `.pflichtteilsverzicht` (§ 551): Sohn 2 erhält nur 20 000 € aus dem Nachlass, Sohn 1 zahlt
      **0 €** (`.keineHaftung`).
    * `.erbverzicht` (§ 551 Abs 2): Sohn 2 erhält **0 €**.
    * `.gemindert776` (§ 776): geminderter Pflichtteil `1/8 × 420 000 = 52 500 €` → Sohn 2 erhält
      20 000 € aus dem Nachlass + **32 500 €** von Sohn 1. -/
theorem ueberempfang_758_abs3_und_sachhaftung_789_abs3 :
    let eRedlich := rechneGesetzlichMitPflichtteilsschutz 2000000 40000000 true false .berechtigt
    let eUnredlich := rechneGesetzlichMitPflichtteilsschutz 2000000 40000000 true true .berechtigt
    let ePfv := rechneGesetzlichMitPflichtteilsschutz 2000000 40000000 true false .pflichtteilsverzicht
    let eEv := rechneGesetzlichMitPflichtteilsschutz 2000000 40000000 true false .erbverzicht
    let eGemindert := rechneGesetzlichMitPflichtteilsschutz 2000000 40000000 true false .gemindert776
    let pTestament := rechnePflichtteilMitSchenkung 2000000 0 40000000 0 Quote.viertel
      (some Quote.viertel) 40000000 false
    eRedlich.ausErbteilung755Cent = 2000000 ∧
    eRedlich.herausgabeAusErbteilung755Cent = 0 ∧
    eRedlich.pflichtteilsergaenzung758Abs3Cent = 8500000 ∧
    eRedlich.effektivGesamtKind2Cent = 10500000 ∧
    eRedlich.haftungsartKind1 = .sachhaftungMitGeschenk789Abs3 ∧
    eUnredlich.haftungsartKind1 = .gesamtesVermoegenBeiUnredlichemVerlust790 ∧
    pTestament.haftungGeschenknehmer789Cent = 8500000 ∧
    pTestament.haftungsart = .sachhaftungMitGeschenk789Abs3 ∧
    ePfv.effektivGesamtKind2Cent = 2000000 ∧
    ePfv.pflichtteilsergaenzung758Abs3Cent = 0 ∧
    ePfv.haftungsartKind1 = .keineHaftung ∧
    eEv.effektivGesamtKind2Cent = 0 ∧
    eGemindert.pflichtteilsergaenzung758Abs3Cent = 3250000 ∧
    eGemindert.effektivGesamtKind2Cent = 5250000 := by
  decide

/-- Hauptsatz 4 (§ 789 Abs 2 & § 791 Abs 1 ABGB — anteilige Haftung und Haftungsbeschränkung des
    pflichtteilsberechtigten Geschenknehmers auf den Überschuss über seinen eigenen Pflichtteil):
    Erhält Beschenkter A 120 000 € und ein weiterer Beschenkter B (innerhalb der 2-Jahres-Frist)
    280 000 € (Nachlass 0 €, Bemessungsgrundlage 400 000 €), beträgt der Pflichtteil von Sohn 2
    100 000 € (`1/4`). Nach **§ 789 Abs 2 ABGB** haften beide Geschenknehmer anteilig im Verhältnis
    ihrer Geschenke: auf den 120 000-€-Anteil entfallen **30 000 €** (`120/400 × 100 000`), auf den
    280 000-€-Anteil **70 000 €**.
    * Ist A ein **nicht pflichtteilsberechtigter Dritter**, haftet er auf seinen vollen anteiligen
      Betrag von **30 000 €**.
    * Ist A hingegen **Sohn 1** (eigener Pflichtteil `1/4 × 400 000 = 100 000 €`), kappt
      **§ 791 Abs 1 ABGB** seine Haftung weiter auf den Überschuss `120 000 - 100 000 =` **20 000 €**! -/
theorem haftung_791_begrenzt_auf_ueberschuss :
    let kindHaftung := rechnePflichtteilMitSchenkung 0 0 40000000 0 Quote.viertel
      (some Quote.viertel) 12000000 false
    let dritterHaftung := rechnePflichtteilMitSchenkung 0 0 40000000 0 Quote.viertel
      none 12000000 false
    let zweiterDritterHaftung := rechnePflichtteilMitSchenkung 0 0 40000000 0 Quote.viertel
      none 28000000 false
    kindHaftung.geldpflichtteilCent = 10000000 ∧
    kindHaftung.haftungGeschenknehmer789Cent = 2000000 ∧
    dritterHaftung.haftungGeschenknehmer789Cent = 3000000 ∧
    zweiterDritterHaftung.haftungGeschenknehmer789Cent = 7000000 := by
  decide

/-- Anwendung von OGH RS0143694 (`2Ob162/25z`, 20. Jänner 2026, `ECLI:AT:OGH0002:2026:RS0143694`,
    wörtlich für ein Nutzungsrecht „eines Dritten“), OGH RS0133516 (`ECLI:AT:OGH0002:2021:RS0133516`)
    und Folgerung aus dem weiten Schenkungsbegriff (§ 781 Abs 2 Z 6 ABGB, OGH RS0133551):
    1. Für *jedes* Ausmaß an Mieteinnahmen zu Lebzeiten der Mutter (`mieten`) gilt: Sie werden
       beim Pflichtteil **niemals** hinzugerechnet (`hinzurechnungLebenszeitMietenCent = 0`,
       Bemessungsgrundlage unabhängig von `mieten`).
    2. Die Bemessungsgrundlage entspricht sowohl bei Erlöschen mit dem Tod als auch bei Fortbestand
       über den Tod hinaus (solange der Restwert den Hauswert nicht übersteigt) exakt dem vollen
       unbelasteten Hauswert `hausWert` — im Fortbestandsfall muss sich Sohn 1 aber den
       kapitalisierten Restwert ab dem Todestag auf seinen eigenen Pflichtteil anrechnen lassen. -/
theorem fruchtgenuss_lebenszeit_nicht_hinzuzurechnen_rs0143694
    (hausWert mieten1 mieten2 restWert : Nat) (bestehtFort : Bool) :
    let r1 := bewerteFruchtgenussFuerPflichtteil ⟨hausWert, mieten1, bestehtFort, restWert⟩
    let r2 := bewerteFruchtgenussFuerPflichtteil ⟨hausWert, mieten2, bestehtFort, restWert⟩
    r1.hinzurechnungLebenszeitMietenCent = 0 ∧
    r1 = r2 ∧
    r1.bemessungsgrundlageCent = hausWert := by
  unfold bewerteFruchtgenussFuerPflichtteil
  cases bestehtFort <;> simp <;> omega

end AustrianLawLean.ABGB.Schenkungsanrechnung
