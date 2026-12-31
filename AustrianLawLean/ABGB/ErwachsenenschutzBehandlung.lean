import AustrianLawLean.ABGB.Erwachsenenschutz
import AustrianLawLean.PatVG.Patientenverfuegung

/-!
# Erwachsenenschutz: Behandlung, Sterilisation, Forschung, Wohnort (§§ 252 bis 257 ABGB)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (§ 250 am 29. Dezember 2026), CC BY 4.0. ABGB (Gesetzesnummer 10001622):
§ 252 (`NOR40193058`), § 253 (`NOR40193059`), § 254 (`NOR40193060`), § 255 (`NOR40193061`), § 256
(`NOR40204924`), § 257 (`NOR40193063`).

Zitate:
* **§ 252 Abs 1 Satz 1 ABGB:** „In eine medizinische Behandlung kann eine volljährige Person, soweit sie
  entscheidungsfähig ist, nur selbst einwilligen.“ Abs 3: „Kann durch Unterstützung im Sinn des Abs. 2
  die Entscheidungsfähigkeit der volljährigen Person hergestellt werden, so ist ihre Einwilligung in die
  medizinische Behandlung ausreichend, andernfalls ist nach § 253 vorzugehen.“
* **§ 253 Abs 1 ABGB:** „Eine medizinische Behandlung an einer volljährigen Person, die nicht
  entscheidungsfähig ist, bedarf der Zustimmung ihres Vorsorgebevollmächtigten oder
  Erwachsenenvertreters, dessen Wirkungsbereich diese Angelegenheit umfasst. Er hat sich dabei vom Willen
  der vertretenen Person leiten zu lassen. Im Zweifel ist davon auszugehen, dass diese eine medizinisch
  indizierte Behandlung wünscht.“
* **§ 253 Abs 3 ABGB:** „Die Zustimmung des Vorsorgebevollmächtigten oder Erwachsenenvertreters ist nicht
  erforderlich, wenn mit der damit einhergehenden Verzögerung eine Gefährdung des Lebens, die Gefahr einer
  schweren Schädigung der Gesundheit oder starke Schmerzen verbunden wären. Dauert die medizinische
  Behandlung voraussichtlich auch nach Abwendung dieser Gefahrenmomente noch an, so ist sie zu beginnen
  und unverzüglich die Zustimmung des Vertreters zur weiteren Behandlung einzuholen bzw. das Gericht zur
  Bestellung eines Vertreters oder zur Erweiterung seines Wirkungsbereichs anzurufen.“
* **§ 253 Abs 4 ABGB:** „Hat die im Behandlungszeitpunkt nicht entscheidungsfähige Person die
  medizinische Behandlung in einer verbindlichen Patientenverfügung abgelehnt und gibt es keine Hinweise
  auf die Unwirksamkeit der Patientenverfügung, so muss die Behandlung ohne Befassung eines Vertreters
  unterbleiben.“
* **§ 254 Abs 1 ABGB:** „Gibt eine nicht entscheidungsfähige Person ihrem Vorsorgebevollmächtigten oder
  Erwachsenenvertreter oder dem Arzt gegenüber zu erkennen, dass sie die medizinische Behandlung oder
  deren Fortsetzung ablehnt, so bedarf die Zustimmung des Vorsorgebevollmächtigten oder
  Erwachsenenvertreters zur Behandlung der Genehmigung des Gerichts.“ Abs 3 Satz 1: „Die Genehmigung oder
  Ersetzung der Zustimmung durch das Gericht oder die Bestellung eines anderen Vertreters ist nicht
  erforderlich, wenn mit der mit solchen Gerichtsverfahren einhergehenden Verzögerung eine Gefährdung des
  Lebens, die Gefahr einer schweren Schädigung der Gesundheit oder starke Schmerzen verbunden wären.“
* **§ 255 ABGB:** „(1) Ein Vorsorgebevollmächtigter oder Erwachsenenvertreter darf einer medizinischen
  Maßnahme, die eine dauernde Fortpflanzungsunfähigkeit der vertretenen nicht entscheidungsfähigen Person
  zum Ziel hat, nicht zustimmen, es sei denn, dass sonst wegen eines dauerhaften körperlichen Leidens
  eine Gefährdung des Lebens oder die Gefahr einer schweren Schädigung der Gesundheit oder starker
  Schmerzen besteht. (2) Die Zustimmung des Vorsorgebevollmächtigten oder Erwachsenenvertreters bedarf der
  gerichtlichen Genehmigung.“
* **§ 256 ABGB** (Auszug): „(1) Ebenso darf ein Vorsorgebevollmächtigter oder Erwachsenenvertreter einer
  medizinischen Forschung, die mit einer Beeinträchtigung der körperlichen Unversehrtheit oder der
  Persönlichkeit der vertretenen nicht entscheidungsfähigen Person verbunden ist, nicht zustimmen, es sei
  denn, dass diese für deren Gesundheit oder Wohlbefinden von unmittelbarem Nutzen sein kann. Die
  Zustimmung bedarf der gerichtlichen Genehmigung, außer es liegt eine befürwortende Stellungnahme einer
  für die jeweilige Krankenanstalt eingerichteten Ethikkommission vor. (2) Gibt eine nicht
  entscheidungsfähige Person ihrem Vorsorgebevollmächtigten oder Erwachsenenvertreter oder dem Arzt
  gegenüber zu erkennen, dass sie die Forschung oder deren Fortsetzung ablehnt, so hat diese zu
  unterbleiben, es sei denn, das Wohl der vertretenen Person wäre sonst erheblich gefährdet. Die
  Zustimmung des gesetzlichen Vertreters bedarf diesfalls auch bei Vorliegen einer befürwortenden
  Stellungnahme einer Ethikkommission der gerichtlichen Genehmigung.“
* **§ 250 Abs 2 ABGB:** „Gibt die vertretene Person zu erkennen, dass sie die geplante Vertretungshandlung ablehnt, so hat diese bei sonstiger
  Rechtsunwirksamkeit zu unterbleiben, es sei denn, das Wohl der vertretenen Person wäre sonst erheblich gefährdet.“ (`NOR40193056`)
* **§ 257 ABGB:** „(1) Über eine Änderung des Wohnortes kann eine volljährige Person, soweit sie
  entscheidungsfähig ist, nur selbst entscheiden. (2) Ist sie nicht entscheidungsfähig, so hat der
  Vorsorgebevollmächtigte oder Erwachsenenvertreter, dessen Wirkungsbereich diese Angelegenheit umfasst,
  die Entscheidung zu treffen, sofern dies zur Wahrung des Wohles der vertretenen Person erforderlich
  ist. (3) Soll der Wohnort der vertretenen Person dauerhaft geändert werden, so bedarf es zuvor der
  gerichtlichen Genehmigung. Bis zum Vorliegen der gerichtlichen Entscheidung kann der Wohnort der
  vertretenen Person geändert werden, sofern eine Rückkehr möglich ist. (4) Abs. 3 gilt für den
  Vorsorgebevollmächtigten sinngemäß, sofern der Wohnort der vertretenen Person dauerhaft ins Ausland
  verlegt werden soll.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ABGB §253" --gericht Justiz` (2 Treffer: RS0117813 zu § 246 Abs 3 Z 2,
§ 253 aF und § 282 aF, also zum früheren Recht; RS0048965 zu § 253 ff aF). Für die geltenden §§ 252 bis 254
fand sich kein Rechtssatz; die Rechtsprechung zum früheren Recht wird hier nicht ausgewertet.

## Befunde

* **Wer entscheidet über die Behandlung (`entscheidungsfaehig_nur_selbst`):** Wer entscheidungsfähig ist,
  willigt nur selbst ein, auch wenn ein Vertreter mit Wirkungsbereich Medizin besteht (§ 252 Abs 1).
* **Verbindliche Patientenverfügung geht vor (`patientenverfuegung_geht_vor`):** Hat die nicht
  entscheidungsfähige Person die Behandlung in einer verbindlichen Patientenverfügung abgelehnt (ohne
  Hinweise auf deren Unwirksamkeit), unterbleibt sie, auch bei Notfall, mit Zustimmung des Vertreters und
  bei Ablehnung (§ 253 Abs 4). **Annahme:** Die Verfügung ist bekannt oder wird ohne gefährliche
  Verzögerung gefunden; nach § 12 PatVG bleibt die medizinische Notfallversorgung unberührt, wenn der mit
  der Suche nach einer Patientenverfügung verbundene Zeitaufwand das Leben oder die Gesundheit ernstlich
  gefährdet (nicht modelliert). Eine nur „beachtliche“ Verfügung (etwa nach acht Jahren, § 7 PatVG) hat
  diese Wirkung nicht (`beachtliche_verfuegung_bindet_nicht`). Steht die Unwirksamkeit nach § 10 Abs 1 Z 3 PatVG nicht fest
  (Status `unwirksamkeitOffen`), steht auch die Verbindlichkeit nicht fest; `verbindlicheAblehnungFeststehend` ist dann
  `false`, und das Modell lässt die Verfügung unberücksichtigt, ohne die Zustimmung offen zu lassen (Lücke, siehe `reviews/2026-12-11-ap209c2-wertungen.md`, Entscheidungen für Harald).
* **Ablehnung durch die Person braucht das Gericht (`ablehnung_braucht_gericht`):** Gibt die nicht
  entscheidungsfähige Person zu erkennen, dass sie die Behandlung ablehnt, genügt die Zustimmung des
  Vertreters nicht; es braucht die gerichtliche Genehmigung (§ 254 Abs 1), außer im Notfall (Abs 3).
* **Notfall (`notfall_keine_zustimmung`):** Bei Gefährdung des Lebens, Gefahr schwerer Gesundheitsschäden
  oder starken Schmerzen ist weder die Zustimmung des Vertreters noch die Genehmigung des Gerichts
  erforderlich (§ 253 Abs 3, § 254 Abs 3), aber nicht gegen eine bekannte verbindliche
  Patientenverfügung (zum Vorbehalt des § 12 PatVG siehe oben).
* **Ohne Vertreter fehlt die Zustimmung (`ohne_zustaendigen_vertreter_fehlt_zustimmung`):** Nur ein
  Vertreter, dessen Wirkungsbereich die medizinische Behandlung (§ 269 Abs 1 Z 5) umfasst, kann zustimmen.
* **Sterilisation und Forschung (`sterilisation_immer_mit_gericht`, `forschung_ablehnung_geht_vor`):**
  Sterilisation ist nur bei lebensbedrohlichem oder schwer gesundheitsgefährdendem dauerhaftem Leiden
  zulässig, dann nur mit Gerichtsgenehmigung. Lehnt die Person Forschung ab, unterbleibt sie, außer ihr
  Wohl wäre sonst erheblich gefährdet; dann braucht es die Gerichtsgenehmigung auch bei befürwortender
  Ethikkommission.
* **Wohnort (`wohnort_dauerhaft_vorher_gericht`):** Ein dauerhafter Wohnortwechsel braucht zuvor die
  Gerichtsgenehmigung; bis zur Entscheidung ist ein Wechsel nur zulässig, wenn die Rückkehr möglich ist.
* **Ablehnung beim Wohnort (`wohnort_ablehnung_unterbleibt`):** Zeigt die nicht entscheidungsfähige Person, dass sie den Umzug ablehnt, und ist
  ihr Wohl sonst nicht erheblich gefährdet, hat die Vertretungshandlung zu unterbleiben (§ 250 Abs 2), auch mit Gerichtsgenehmigung. Ist das
  Wohl erheblich gefährdet, gelten die Regeln des § 257 weiter, also auch die Genehmigung nach Abs 3. Das Gesetz verlangt wegen der Ablehnung
  allein keine zusätzliche Genehmigung.

## Nicht modelliert

* Ob jemand entscheidungsfähig ist (§ 24 Abs 2; Parameter), ob die Behandlung „medizinisch indiziert“
  ist, ob eine Gefährdung im Sinn des Notfalls vorliegt, ob die Patientenverfügung die konkrete
  Behandlung erfasst (Parameter, bei der Verfügung `PatVG.Patientenverfuegung`), die Pflicht zur
  Unterstützung (§ 252 Abs 2), die Aufklärung (§ 252 Abs 4, § 253 Abs 2), die Ersetzung der Zustimmung
  durch das Gericht (§ 254 Abs 2), ob eine Ablehnung bei der Sterilisation neben der Gerichtsgenehmigung des § 255 Abs 2 nach § 250 Abs 2 wirkt
  (`sterilisation` liest die Ablehnung nicht), die Behandlung nach dem Notfall nur als Pflicht (`nachNotfall`).
* Die Gerichtsverfahren selbst, Beschaffenheit der Ethikkommission, die Einzelheiten des
  Wohnortwechsels (Heimvertrag, Rückkehrmöglichkeit als Tatsache), die Erforderlichkeit zur Wahrung des
  Wohles (Parameter). Die Sonderregel für Vorsorgebevollmächtigte beim Wohnort (§ 257 Abs 4:
  Gerichtsgenehmigung nur bei dauerhafter Verlegung ins Ausland) ist in `wohnort` abgebildet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 250 Abs 2, 252 bis 257 ABGB | `wohnort_ablehnung_unterbleibt`, `patientenverfuegung_geht_vor`, `ablehnung_braucht_gericht`, `notfall_keine_zustimmung`, `wohnort_dauerhaft_vorher_gericht`, `Behandlung.mitVerfuegung`, `mitVerfuegung_wie_feststehend`, `mitVerfuegung_offen_unterbleibt_nicht` (offene Wirksamkeit der Patientenverfügung als »Hinweise« im Sinn des § 253 Abs 4 ABGB)

namespace AustrianLawLean.ABGB.ErwachsenenschutzBehandlung

open ABGB.Erwachsenenschutz (Bereich)

/-- Wer in die Behandlung einwilligt oder was das Gesetz sonst als Ergebnis vorsieht. -/
inductive Zustimmung where
  /-- Die entscheidungsfähige Person willigt selbst ein (§ 252 Abs 1, 3). -/
  | patientSelbst
  /-- Der Vertreter mit Wirkungsbereich Medizin stimmt zu (§ 253 Abs 1). -/
  | vertreter
  /-- Der Vertreter stimmt zu und das Gericht muss genehmigen (§ 254 Abs 1). -/
  | vertreterMitGericht
  /-- Die Behandlung muss ohne Befassung eines Vertreters unterbleiben (§ 253 Abs 4). -/
  | unterbleibt
  /-- Weder Zustimmung des Vertreters noch Genehmigung des Gerichts ist erforderlich (§ 253 Abs 3,
      § 254 Abs 3). -/
  | keineZustimmungNoetigNotfall
  /-- Die erforderliche Zustimmung fehlt, weil kein Vertreter mit passendem Wirkungsbereich besteht
      (§ 253 Abs 1); wie es weitergeht, sagt der Paragraph nicht (Bestellung nach § 271 möglich). -/
  | zustimmungFehlt
  deriving DecidableEq, Repr

/-- Der Behandlungsfall: Parameter für alle unbestimmten Begriffe. -/
structure Behandlung where
  /-- Die Person ist (nötigenfalls nach Unterstützung nach § 252 Abs 2, 3) entscheidungsfähig. -/
  entscheidungsfaehig : Bool
  /-- Die Bereiche, die der Vertretungsbefugnis eines Vorsorgebevollmächtigten oder
      Erwachsenenvertreters unterliegen (leer, wenn es keinen gibt). -/
  vertreterBereiche : List Bereich := []
  /-- Die nicht entscheidungsfähige Person hat die Behandlung in einer verbindlichen
      Patientenverfügung abgelehnt (§ 253 Abs 4). -/
  verbindlichAbgelehnt : Bool := false
  /-- Es gibt Hinweise auf die Unwirksamkeit der Patientenverfügung (§ 253 Abs 4). Bei offener Wirksamkeit (`Status.unwirksamkeitOffen`)
      setzt `Behandlung.mitVerfuegung` es auf `true` (Annahme des Modells über das Wort „Hinweise“, siehe dort). -/
  hinweiseUnwirksam : Bool := false
  /-- Mit der Verzögerung wären eine Gefährdung des Lebens, die Gefahr einer schweren Schädigung der
      Gesundheit oder starke Schmerzen verbunden (§ 253 Abs 3, § 254 Abs 3). Wertung. -/
  notfall : Bool := false
  /-- Die Person gibt zu erkennen, dass sie die Behandlung oder deren Fortsetzung ablehnt
      (§ 254 Abs 1). -/
  lehntAb : Bool := false
  deriving DecidableEq, Repr

/-- Der Vertreter ist zuständig: sein Wirkungsbereich umfasst die medizinische Behandlung
    (§ 253 Abs 1, § 269 Abs 1 Z 5). -/
def Behandlung.vertreterZustaendig (b : Behandlung) : Bool :=
  b.vertreterBereiche.contains .medizin

/-- Wer zustimmen muss, nach §§ 252 bis 254: zuerst die entscheidungsfähige Person selbst; dann geht
    die verbindliche Patientenverfügung vor (§ 253 Abs 4); dann der Notfall; dann die Ablehnung durch
    die Person (Gericht, § 254 Abs 1); sonst der Vertreter. -/
def Behandlung.zustimmung (b : Behandlung) : Zustimmung :=
  if b.entscheidungsfaehig then .patientSelbst
  else if b.verbindlichAbgelehnt && !b.hinweiseUnwirksam then .unterbleibt
  else if b.notfall then .keineZustimmungNoetigNotfall
  else if !b.vertreterZustaendig then .zustimmungFehlt
  else if b.lehntAb then .vertreterMitGericht
  else .vertreter

/-- Es steht fest, dass die Ablehnung in einer Patientenverfügung eine verbindliche ist; das bestimmt `PatVG`: Nur der
    Status `verbindlich` zählt, nicht `beachtlich`. `false` heißt **nicht** „nicht verbindlich“: Beim Status
    `unwirksamkeitOffen` (die Wertung nach § 10 Abs 1 Z 3 PatVG ist offen, AP 209c) ist es auch `false`, obwohl weder
    Verbindlichkeit noch Unverbindlichkeit feststeht; einen Offen-Ausgang der Zustimmung kennt dieses Modul nicht. Wer eine Verfügung
    mit Status in den Behandlungsfall nimmt, nutzt `Behandlung.mitVerfuegung`; dort steht die Annahme zu „Hinweisen“. -/
def verbindlicheAblehnungFeststehend (s : PatVG.Patientenverfuegung.Status) : Bool :=
  decide (s = .verbindlich)

/-- Der Behandlungsfall mit einer Patientenverfügung, die diese Behandlung ablehnt und deren Status `s` ist (`PatVG`). Setzt
    `verbindlichAbgelehnt` genau dann, wenn die Ablehnung verbindlich ist (`verbindlicheAblehnungFeststehend`) oder ihre Unwirksamkeit
    offen ist, und bei `Status.unwirksamkeitOffen` zugleich `hinweiseUnwirksam := true`; die übrigen Felder bleiben.

    **Anwendung des Wortlauts »Hinweise«** (§ 253 Abs 4 ABGB: „und gibt es keine Hinweise auf die Unwirksamkeit der
    Patientenverfügung“): Das Gesetz knüpft an Hinweise, nicht an Gewissheit. Ist die Wirksamkeit offen (die Wertung nach § 10 Abs 1 Z 3
    PatVG), gibt es einen Anlass, also einen Hinweis; die Behandlung unterbleibt dann nicht nach Abs 4, und es gilt die Zustimmung
    des Vertreters (Abs 1, Abs 3 und § 254). Das ist eine Annahme des Modells über das Wort „Hinweise“ (weder Rechtsprechung noch Lehre dazu gelesen:
    das RIS Justiz nennt zu »ABGB §253« nur RS0117813 und RS0048965, beide zu älteren Fassungen
    (Sachwalter, Vormund) und nicht zu Abs 4), kein Ergebnis aus den Tatsachen. Das Ergebnis ist dasselbe wie mit `verbindlichAbgelehnt := verbindlicheAblehnungFeststehend s`
    (`mitVerfuegung_wie_feststehend`); der Unterschied liegt in der ausgewiesenen Annahme. Eine eigene Antwort »Verfügung offen« gibt
    es nicht (Paket H1, Entscheidung 13. 12. 2026, #810). -/
def Behandlung.mitVerfuegung (b : Behandlung) (s : PatVG.Patientenverfuegung.Status) : Behandlung :=
  { b with
    verbindlichAbgelehnt := verbindlicheAblehnungFeststehend s || decide (s = .unwirksamkeitOffen)
    hinweiseUnwirksam := b.hinweiseUnwirksam || decide (s = .unwirksamkeitOffen) }

/-- Mit `mitVerfuegung` ändert sich gegenüber `verbindlichAbgelehnt := verbindlicheAblehnungFeststehend s` kein Ergebnis: Bei offener
    Wirksamkeit unterbleibt die Behandlung nicht (Hinweis auf die Unwirksamkeit), ebenso wenn die Ablehnung nicht feststeht. -/
theorem mitVerfuegung_wie_feststehend (b : Behandlung) (s : PatVG.Patientenverfuegung.Status) :
    (b.mitVerfuegung s).zustimmung = { b with verbindlichAbgelehnt := verbindlicheAblehnungFeststehend s }.zustimmung := by
  cases s <;> simp [Behandlung.mitVerfuegung, Behandlung.zustimmung, Behandlung.vertreterZustaendig, verbindlicheAblehnungFeststehend]

/-- Bei offener Wirksamkeit der Verfügung unterbleibt die Behandlung nie nach § 253 Abs 4 (Hinweis auf die Unwirksamkeit), was immer sonst
    gilt. Dass sie bei feststehender Verbindlichkeit unterbleibt, zeigt `mitVerfuegung_beispiele` (und allgemein
    `patientenverfuegung_geht_vor`). -/
theorem mitVerfuegung_offen_unterbleibt_nicht (b : Behandlung) :
    (b.mitVerfuegung .unwirksamkeitOffen).zustimmung ≠ .unterbleibt := by
  simp [Behandlung.mitVerfuegung, Behandlung.zustimmung]
  repeat' split
  all_goals simp

/-- Beispiele: Eine nicht entscheidungsfähige Person, Vertreter für Medizin bestellt, lehnt die Behandlung in einer Patientenverfügung
    ab. Je nach Status der Verfügung: `verbindlich` unterbleibt, `unwirksamkeitOffen` (Hinweis auf die Unwirksamkeit),
    `beachtlich`, `unwirksam` und `keinePatientenverfuegung` führen zum Vertreter. -/
theorem mitVerfuegung_beispiele :
    let b : Behandlung := { entscheidungsfaehig := false, vertreterBereiche := [.medizin], verbindlichAbgelehnt := false,
                            hinweiseUnwirksam := false, notfall := false, lehntAb := false }
    (b.mitVerfuegung .verbindlich).zustimmung = .unterbleibt ∧
    (b.mitVerfuegung .unwirksamkeitOffen).zustimmung = .vertreter ∧
    (b.mitVerfuegung .unwirksamkeitOffen).hinweiseUnwirksam = true ∧
    (b.mitVerfuegung .verbindlich).hinweiseUnwirksam = false ∧
    (b.mitVerfuegung .beachtlich).zustimmung = .vertreter ∧
    (b.mitVerfuegung .unwirksam).zustimmung = .vertreter ∧
    (b.mitVerfuegung .keinePatientenverfuegung).zustimmung = .vertreter ∧
    -- die Felder je Status: `verbindlichAbgelehnt` bei verbindlich und offen, `hinweiseUnwirksam` nur bei offen
    (b.mitVerfuegung .verbindlich).verbindlichAbgelehnt = true ∧
    (b.mitVerfuegung .unwirksamkeitOffen).verbindlichAbgelehnt = true ∧
    (b.mitVerfuegung .beachtlich).verbindlichAbgelehnt = false ∧
    (b.mitVerfuegung .unwirksam).verbindlichAbgelehnt = false ∧
    (b.mitVerfuegung .keinePatientenverfuegung).verbindlichAbgelehnt = false ∧
    (b.mitVerfuegung .beachtlich).hinweiseUnwirksam = false ∧
    (b.mitVerfuegung .unwirksam).hinweiseUnwirksam = false ∧
    (b.mitVerfuegung .keinePatientenverfuegung).hinweiseUnwirksam = false := by
  decide

/-- Befund (§ 252 Abs 1): Wer entscheidungsfähig ist, willigt nur selbst ein; ein Vertreter, eine
    Patientenverfügung oder ein Notfall ändern daran nichts. -/
theorem entscheidungsfaehig_nur_selbst (b : Behandlung) (h : b.entscheidungsfaehig = true) :
    b.zustimmung = .patientSelbst := by
  simp [Behandlung.zustimmung, h]

/-- Befund (§ 253 Abs 4): Eine verbindlich abgelehnte Behandlung unterbleibt bei nicht
    entscheidungsfähiger Person, unabhängig von Notfall, Vertreter und Ablehnung. -/
theorem patientenverfuegung_geht_vor (b : Behandlung) (hf : b.entscheidungsfaehig = false)
    (ha : b.verbindlichAbgelehnt = true) (hu : b.hinweiseUnwirksam = false) :
    b.zustimmung = .unterbleibt := by
  simp [Behandlung.zustimmung, hf, ha, hu]

/-- Befund (Verbindung zu § 7 PatVG): Eine nach acht Jahren nur noch beachtliche Verfügung ist keine
    verbindliche Ablehnung; sie bindet den Vertreter nicht nach § 253 Abs 4. -/
theorem beachtliche_verfuegung_bindet_nicht :
    verbindlicheAblehnungFeststehend .beachtlich = false ∧ verbindlicheAblehnungFeststehend .verbindlich = true ∧
    verbindlicheAblehnungFeststehend .unwirksam = false ∧ verbindlicheAblehnungFeststehend .unwirksamkeitOffen = false := by
  decide

/-- Befund (§ 254 Abs 1): Lehnt die nicht entscheidungsfähige Person die Behandlung ab, genügt die
    Zustimmung des Vertreters nicht; es braucht die Genehmigung des Gerichts, außer im Notfall oder bei
    einer verbindlichen Verfügung. -/
theorem ablehnung_braucht_gericht (b : Behandlung) (hf : b.entscheidungsfaehig = false)
    (hp : b.verbindlichAbgelehnt = false) (hn : b.notfall = false)
    (hz : b.vertreterZustaendig = true) (hl : b.lehntAb = true) :
    b.zustimmung = .vertreterMitGericht := by
  simp [Behandlung.zustimmung, hf, hp, hn, hz, hl]

/-- Befund (§ 253 Abs 3, § 254 Abs 3): Im Notfall ist keine Zustimmung erforderlich, solange keine
    verbindliche Patientenverfügung entgegensteht. -/
theorem notfall_keine_zustimmung (b : Behandlung) (hf : b.entscheidungsfaehig = false)
    (hp : b.verbindlichAbgelehnt = false) (hn : b.notfall = true) :
    b.zustimmung = .keineZustimmungNoetigNotfall := by
  simp [Behandlung.zustimmung, hf, hp, hn]

/-- Befund (§ 253 Abs 1): Ohne Vertreter, dessen Wirkungsbereich die Behandlung umfasst, fehlt die
    Zustimmung (außer Notfall oder verbindliche Verfügung). -/
theorem ohne_zustaendigen_vertreter_fehlt_zustimmung (b : Behandlung)
    (hf : b.entscheidungsfaehig = false) (hp : b.verbindlichAbgelehnt = false)
    (hn : b.notfall = false) (hz : b.vertreterZustaendig = false) :
    b.zustimmung = .zustimmungFehlt := by
  simp [Behandlung.zustimmung, hf, hp, hn, hz]

/-- Beispiele für alle Ausgänge. Der Vertreter ist für Medizin (Z 5) bestellt, das Vermögen allein
    genügt nicht. -/
example :
    ({ entscheidungsfaehig := true } : Behandlung).zustimmung = .patientSelbst ∧
    ({ entscheidungsfaehig := false, vertreterBereiche := [.medizin] } : Behandlung).zustimmung
      = .vertreter ∧
    ({ entscheidungsfaehig := false, vertreterBereiche := [.medizin], lehntAb := true } :
      Behandlung).zustimmung = .vertreterMitGericht ∧
    ({ entscheidungsfaehig := false, vertreterBereiche := [.medizin], verbindlichAbgelehnt := true } :
      Behandlung).zustimmung = .unterbleibt ∧
    ({ entscheidungsfaehig := false, vertreterBereiche := [.medizin], verbindlichAbgelehnt := true,
       hinweiseUnwirksam := true } : Behandlung).zustimmung = .vertreter ∧
    ({ entscheidungsfaehig := false, notfall := true } : Behandlung).zustimmung
      = .keineZustimmungNoetigNotfall ∧
    ({ entscheidungsfaehig := false, vertreterBereiche := [.vermoegen] } : Behandlung).zustimmung
      = .zustimmungFehlt := by
  decide

/-- § 253 Abs 3 Satz 2: Was nach einem Notfall zu tun ist. -/
inductive NachNotfall where
  /-- Nichts weiter: die Gefahr ist abgewendet, die Behandlung ist beendet. -/
  | nichtsWeiter
  /-- Die Behandlung ist zu beginnen und unverzüglich die Zustimmung des Vertreters zur weiteren
      Behandlung einzuholen bzw. das Gericht zur Bestellung eines Vertreters oder zur Erweiterung seines
      Wirkungsbereichs anzurufen. -/
  | beginnenUndZustimmungEinholen
  deriving DecidableEq, Repr

/-- § 253 Abs 3 Satz 2 (ebenso § 254 Abs 3 Satz 2 mit dem Gericht): Dauert die Behandlung voraussichtlich
    nach Abwendung der Gefahr an, ist sie zu beginnen und unverzüglich die Zustimmung einzuholen. -/
def nachNotfall (dauertAn : Bool) : NachNotfall :=
  if dauertAn then .beginnenUndZustimmungEinholen else .nichtsWeiter

/-- Beispiel: beide Ausgänge. -/
example : nachNotfall true = .beginnenUndZustimmungEinholen ∧ nachNotfall false = .nichtsWeiter := by
  decide

/-! ## Sterilisation und Forschung (§§ 255, 256) -/

/-- Ergebnis für Sterilisation (§ 255). -/
inductive SterilisationErg where
  /-- Der Vertreter darf nicht zustimmen (§ 255 Abs 1). -/
  | unzulaessig
  /-- Der Vertreter darf zustimmen, die Zustimmung braucht die gerichtliche Genehmigung
      (§ 255 Abs 1 Ausnahme, Abs 2). -/
  | nurMitGerichtsgenehmigung
  deriving DecidableEq, Repr

/-- § 255: Zustimmung zu einer Maßnahme mit dem Ziel dauernder Fortpflanzungsunfähigkeit nur, wenn
    sonst wegen eines dauerhaften körperlichen Leidens Lebensgefahr, die Gefahr einer schweren
    Schädigung der Gesundheit oder starke Schmerzen bestehen (Parameter), und dann nur mit
    gerichtlicher Genehmigung. -/
def sterilisation (gefahrWegenLeidens : Bool) : SterilisationErg :=
  if gefahrWegenLeidens then .nurMitGerichtsgenehmigung else .unzulaessig

/-- Befund (§ 255): Eine Zustimmung ohne gerichtliche Genehmigung gibt es nie (der Ergebnistyp kennt
    keine solche Möglichkeit); der Vertreter darf nur bei Gefahr wegen des Leidens zustimmen, und dann
    nur mit Genehmigung. -/
theorem sterilisation_immer_mit_gericht (g : Bool) :
    (sterilisation g = .nurMitGerichtsgenehmigung ↔ g = true) ∧
    (sterilisation g = .unzulaessig ↔ g = false) := by
  cases g <;> simp [sterilisation]

/-- Ergebnis für Forschung (§ 256). -/
inductive ForschungErg where
  /-- Die Forschung unterbleibt (Ablehnung der Person, § 256 Abs 2). -/
  | unterbleibt
  /-- Der Vertreter darf nicht zustimmen (§ 256 Abs 1 Satz 1). -/
  | unzulaessig
  /-- Der Vertreter darf zustimmen, mit gerichtlicher Genehmigung. -/
  | mitGerichtsgenehmigung
  /-- Der Vertreter darf zustimmen; wegen einer befürwortenden Ethikkommission ist keine gerichtliche
      Genehmigung erforderlich (§ 256 Abs 1 Satz 2). -/
  | ohneGerichtsgenehmigung
  deriving DecidableEq, Repr

/-- § 256: Medizinische Forschung mit Beeinträchtigung der körperlichen Unversehrtheit oder der
    Persönlichkeit. Lehnt die Person ab, unterbleibt sie, außer ihr Wohl wäre sonst erheblich gefährdet
    (Abs 2). Ohne unmittelbaren Nutzen für Gesundheit oder Wohlbefinden darf der Vertreter nicht
    zustimmen (Abs 1 Satz 1). Sonst braucht die Zustimmung die Genehmigung des Gerichts, außer bei
    befürwortender Ethikkommission; bei Ablehnung der Person und erheblicher Gefährdung aber auch mit
    Ethikkommission (Abs 2 Satz 2). -/
def forschung (lehntAb wohlErheblichGefaehrdet nutzen ethikBefuerwortet : Bool) : ForschungErg :=
  if lehntAb && !wohlErheblichGefaehrdet then .unterbleibt
  else if !nutzen then .unzulaessig
  else if ethikBefuerwortet && !lehntAb then .ohneGerichtsgenehmigung
  else .mitGerichtsgenehmigung

/-- Befund (§ 256 Abs 2): Lehnt die Person die Forschung ab und ist ihr Wohl sonst nicht erheblich
    gefährdet, unterbleibt sie, auch bei Nutzen und befürwortender Ethikkommission. -/
theorem forschung_ablehnung_geht_vor (w n e : Bool) (hw : w = false) :
    forschung true w n e = .unterbleibt := by
  simp [forschung, hw]

/-- Beispiele für alle Ausgänge. -/
example :
    sterilisation true = .nurMitGerichtsgenehmigung ∧ sterilisation false = .unzulaessig ∧
    forschung true false true true = .unterbleibt ∧
    forschung false false false true = .unzulaessig ∧
    forschung false false true false = .mitGerichtsgenehmigung ∧
    forschung false false true true = .ohneGerichtsgenehmigung ∧
    forschung true true true true = .mitGerichtsgenehmigung := by
  decide

/-! ## Änderung des Wohnortes (§ 257) -/

/-- Ergebnis zur Änderung des Wohnortes. -/
inductive WohnortErg where
  /-- Die entscheidungsfähige Person entscheidet selbst (§ 257 Abs 1). -/
  | selbst
  /-- Der Vertreter entscheidet (§ 257 Abs 2); ein dauerhafter Wechsel braucht zuvor die gerichtliche
      Genehmigung (Abs 3). -/
  | vertreter
  /-- Der Vertreter entscheidet, nach vorheriger gerichtlicher Genehmigung (§ 257 Abs 3, 4). -/
  | vertreterNachGerichtsgenehmigung
  /-- Dauerhaft, die Genehmigung steht aus: Der Wohnort darf bis zur gerichtlichen Entscheidung
      geändert werden, sofern eine Rückkehr möglich ist (§ 257 Abs 3 Satz 2). -/
  | vorlaeufigBisGericht
  /-- Die Person lehnt ab und ihr Wohl ist sonst nicht erheblich gefährdet: Die Vertretungshandlung hat zu unterbleiben (§ 250 Abs 2). -/
  | unterbleibt
  deriving DecidableEq, Repr

/-- § 257: Wohnortänderung. Entscheidungsfähige entscheiden selbst. Sonst entscheidet der Vertreter,
    sofern das zur Wahrung des Wohles erforderlich ist (`none`, wenn nicht: das Gesetz regelt das nicht
    weiter oder der Vertreter hat keinen Wirkungsbereich). Dauerhafte Änderung: zuvor
    Gerichtsgenehmigung; bis dahin ist eine Änderung nur zulässig, wenn die Rückkehr möglich ist
    (sonst `none`). Der Vorsorgebevollmächtigte braucht die Genehmigung nur bei dauerhafter Verlegung ins
    Ausland (Abs 4). Lehnt die Person den Umzug ab (`b.lehntAb`) und ist ihr Wohl sonst nicht erheblich gefährdet, unterbleibt er
    (§ 250 Abs 2); sonst gilt das Gesagte, auch die Genehmigung nach Abs 3. -/
def wohnort (b : Behandlung) (erforderlichFuerWohl dauerhaft rueckkehrMoeglich genehmigt
    vorsorgebevollmaechtigt insAusland wohlErheblichGefaehrdet : Bool) : Option WohnortErg :=
  if b.entscheidungsfaehig then some .selbst
  else if !(b.vertreterBereiche.contains .wohnortHeim) || !erforderlichFuerWohl then none
  else if b.lehntAb && !wohlErheblichGefaehrdet then some .unterbleibt
  else if !dauerhaft then some .vertreter
  else if vorsorgebevollmaechtigt && !insAusland then some .vertreter
  else if genehmigt then some .vertreterNachGerichtsgenehmigung
  else if rueckkehrMoeglich then some .vorlaeufigBisGericht
  else none

/-- Befund (§ 257 Abs 3): Ein dauerhafter Wohnortwechsel durch den Erwachsenenvertreter ist nie ohne
    gerichtliche Genehmigung endgültig: ohne Genehmigung nur vorläufig oder gar nicht. -/
theorem wohnort_dauerhaft_vorher_gericht (b : Behandlung) (e r g : Bool)
    (hf : b.entscheidungsfaehig = false) :
    wohnort b e true r false false false g ≠ some .vertreter ∧
    wohnort b e true r false false false g ≠ some .vertreterNachGerichtsgenehmigung := by
  refine ⟨?_, ?_⟩ <;> (unfold wohnort; repeat' split) <;> simp_all

/-- Befund (§ 250 Abs 2): Lehnt die nicht entscheidungsfähige Person den Umzug ab und ist ihr Wohl sonst nicht erheblich gefährdet, entscheidet
    keine Vertretung für den Umzug, weder vorläufig noch mit Genehmigung. -/
theorem wohnort_ablehnung_unterbleibt (b : Behandlung) (e d r gen v a : Bool)
    (hf : b.entscheidungsfaehig = false) (hl : b.lehntAb = true) :
    wohnort b e d r gen v a false ≠ some .vertreter ∧
    wohnort b e d r gen v a false ≠ some .vertreterNachGerichtsgenehmigung ∧
    wohnort b e d r gen v a false ≠ some .vorlaeufigBisGericht := by
  refine ⟨?_, ?_, ?_⟩ <;> (unfold wohnort; repeat' split) <;> simp_all

/-- Beispiele für alle Ausgänge (Wirkungsbereich Wohnort/Heim). -/
example :
    let b : Behandlung := { entscheidungsfaehig := false, vertreterBereiche := [.wohnortHeim] }
    let nein : Behandlung := { b with lehntAb := true }
    wohnort { b with entscheidungsfaehig := true } true true true false false false false = some .selbst ∧
    wohnort b true false true false false false false = some .vertreter ∧
    wohnort b true true true true false false false = some .vertreterNachGerichtsgenehmigung ∧
    wohnort b true true true false false false false = some .vorlaeufigBisGericht ∧
    wohnort b true true false false false false false = none ∧
    wohnort b false false true false false false false = none ∧
    wohnort b true true true false true false false = some .vertreter ∧
    wohnort b true true true false true true false = some .vorlaeufigBisGericht ∧
    wohnort nein true false true false false false false = some .unterbleibt ∧
    wohnort nein true true true true true false false = some .unterbleibt ∧
    wohnort nein true false true false false false true = some .vertreter ∧
    wohnort nein true true true false false false true = some .vorlaeufigBisGericht ∧
    wohnort { nein with entscheidungsfaehig := true } true true true false false false false = some .selbst := by
  decide

end AustrianLawLean.ABGB.ErwachsenenschutzBehandlung
