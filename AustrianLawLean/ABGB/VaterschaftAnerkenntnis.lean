import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Abstammung vom Vater und vom anderen Elternteil: Voraussetzungen, Anerkenntnis, Widerspruch (§§ 144 bis 147 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 144 (`NOR40258355`), § 145 (`NOR40258356`), § 146 (`NOR40192979`), § 147 (`NOR40193042`). Die Mutter (§ 143) und die allgemeinen Regeln (§§ 139 bis 142) stehen in `AbstammungAllgemein`, die gerichtliche Feststellung (§§ 148 bis 150) in `VaterschaftFeststellung`. Der Wortlaut des § 144 Abs 1 Z 1 und Abs 2 Z 1 wird auch in `AustrianLawLean.FMedG.Zulaessigkeit` zum Vergleich zitiert.

Zitate:
* **§ 144 ABGB:** „(1) Vater des Kindes ist der Mann, 1. der mit der Mutter im Zeitpunkt der Geburt des Kindes verheiratet oder in eingetragener Partnerschaft verbunden ist oder als Ehemann oder eingetragener Partner der Mutter nicht früher als 300 Tage vor der Geburt des Kindes verstorben ist oder 2. der die Vaterschaft vor oder nach der Geburt des Kindes anerkannt hat oder 3. dessen Vaterschaft gerichtlich festgestellt ist. (2) Soweit Absatz 1 nicht anwendbar ist, ist anderer Elternteil die Frau oder andere Person, 1. die mit der Mutter im Zeitpunkt der Geburt des Kindes verheiratet oder in eingetragener Partnerschaft verbunden ist oder die als Ehepartner oder eingetragener Partner nicht früher als 300 Tage vor der Geburt des Kindes verstorben ist oder 2. die die Elternschaft vor oder nach der Geburt des Kindes anerkannt hat oder 3. deren Elternschaft gerichtlich festgestellt ist. (3) Auf den anderen Elternteil sind die auf den Vater und die Vaterschaft Bezug nehmenden Bestimmungen in diesem Gesetz und anderen bundesgesetzlichen Vorschriften sinngemäß anzuwenden. Gelten im Verhältnis der Eltern zu ihrem Kind und zwischen den Eltern besondere Rechte und Pflichten, so kommen diese gleichermaßen zur Anwendung. (4) Kommen nach Abs. 1 Z 1 oder Abs. 2 Z 1 mehrere Personen als Vater oder anderer Elternteil in Betracht, so ist Vater oder anderer Elternteil, wer mit der Mutter zuletzt die Ehe geschlossen oder die eingetragene Partnerschaft begründet hat.“
* **§ 145 ABGB:** „(1) Die Vaterschaft oder Elternschaft wird durch persönliche Erklärung in inländischer öffentlicher oder öffentlich-beglaubigter Urkunde anerkannt. Das Anerkenntnis wirkt ab dem Zeitpunkt der Erklärung, sofern die Urkunde oder ihre öffentlich-beglaubigte Abschrift dem Standesbeamten zukommt. (2) Das Anerkenntnis soll eine genaue Bezeichnung der anerkennenden Person, der Mutter und des Kindes, sofern es bereits geboren ist, enthalten. (3) Für Zustimmungen zum Anerkenntnis gelten die Abs. 1 und 2 entsprechend.“
* **§ 146 ABGB:** „(1) Das Kind oder die Mutter, sofern sie entscheidungsfähig sowie am Leben ist, können gegen das Anerkenntnis innerhalb von zwei Jahren ab Kenntnis von dessen Rechtswirksamkeit bei Gericht Widerspruch erheben. (2) Der Lauf der Frist ist gehemmt, solange die zum Widerspruch berechtigte Person minderjährig oder nicht entscheidungsfähig ist oder innerhalb des letzten Jahres der Frist durch ein unvorhergesehenes oder unabwendbares Ereignis am Widerspruch gehindert ist.“
* **§ 147 ABGB:** „(1) Steht zum Zeitpunkt der Anerkennung bereits die Vaterschaft eines anderen Mannes fest, so wird das Anerkenntnis erst rechtswirksam, sobald mit allgemein verbindlicher Wirkung festgestellt ist, dass der andere Mann nicht der Vater des betreffenden Kindes ist. (2) Ein zu einem Zeitpunkt, zu dem die Abstammung des Kindes von einem anderen Mann feststand, abgegebenes Vaterschaftsanerkenntnis wird jedoch rechtswirksam, wenn das Kind dem Anerkenntnis in öffentlicher oder öffentlich beglaubigter Urkunde zustimmt. Ist das Kind minderjährig, so wird das Anerkenntnis überdies nur rechtswirksam, wenn die entscheidungsfähige Mutter selbst den Anerkennenden in der genannten Form als Vater bezeichnet. Das Anerkenntnis wirkt ab dem Zeitpunkt seiner Erklärung, sofern die über diese Erklärung sowie über die Zustimmung zum Anerkenntnis und, falls erforderlich, über die Bezeichnung des Anerkennenden als Vater errichteten Urkunden oder ihre öffentlich-beglaubigten Abschriften dem Standesbeamten zukommen. (3) Der Mann, der als Vater feststand, oder die Mutter, sofern sie entscheidungsfähig sowie am Leben ist und nicht nach Abs. 2 den Anerkennenden als Vater bezeichnet hat, kann gegen das Anerkenntnis bei Gericht Widerspruch erheben. § 146 gilt entsprechend. (4) Für die Zustimmung des minderjährigen Kindes ist der Kinder- und Jugendhilfeträger gesetzlicher Vertreter des Kindes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 144 (54 Treffer), § 145 (38 Treffer), § 146 (11 Treffer), § 147 (13 Treffer), jeweils die ersten zehn gelesen. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH. Die Suche über die Paragrafenzahl allein liefert für die §§ 144 bis 147 überwiegend Rechtssätze zur früheren Fassung (Obsorge, Pflege und Erziehung, Unterhalt); sie sind nicht verwertet.
* **§ 144, OGH RS0143738** (`ECLI:AT:OGH0002:2026:RS0143738`): Der biologische Vater eines minderjährigen Kindes, »der nicht gleichzeitig auch dessen rechtlicher Vater im Sinn des § 144 Abs 1 ABGB ist«, sei weder Elternteil noch sonstiger Verwandter in gerader aufsteigender Linie im Sinn des § 181 Abs 2 ABGB, sodass ihm grundsätzlich kein Antragsrecht nach dieser Bestimmung zukomme. Das Modell bildet den rechtlichen Vater nach § 144 ab, nicht den biologischen.
* **§ 144, OGH RS0128912** (`ECLI:AT:OGH0002:2013:RS0128912`): Das durch Anerkenntnis oder gerichtliche Feststellung begründete Abstammungsverhältnis bleibe »solange bestehen, als es nicht auf dem gesetzlich vorgesehenen Weg beseitigt wird«; eine selbständige Beurteilung als Vorfrage sei ausgeschlossen. Nicht modelliert, siehe `AbstammungAllgemein`.
* **§ 145, OGH RS0130561** (`ECLI:AT:OGH0002:2015:RS0130561`): Eine selbständige Beurteilung der Vaterschaft oder Nichtvaterschaft als Vorfrage im Unterhaltsvorschussverfahren sei ausgeschlossen; ob aber ein Vaterschaftsanerkenntnis oder ein wirkungsloses »Nichtanerkenntnis« vorliege, könne von jeder Behörde als Vorfrage geprüft werden. Nicht modelliert; das Modell trennt nur, ob die Form des § 145 Abs 1 eingehalten ist (`wirkungsbeginn145`).
* **§ 146:** Die gelesenen Rechtssätze zu § 146 betreffen die Obsorge nach der früheren Fassung; nicht verwertet. **§ 147:** Die Rechtssätze RS0122236 und RS0129588 tragen den Normverweis ‚§ 147 Abs 2 idF KindNamRÄG 2013‘, behandeln aber das Antragsrecht des behaupteten biologischen Vaters, das im gelesenen Wortlaut des § 147 nicht steht; nicht verwertet. Die übrigen gelesenen Treffer betreffen die väterliche Gewalt nach früherem Recht.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt: Die gelesenen Rechtssätze zu den §§ 144 bis 147 weichen vom Wortlaut nicht ab oder betreffen die frühere Fassung.

**Wortlautfragen und Nachbarfragen, die das Modell offenlässt:**
* § 144 Abs 1 nennt in Z 1 bis 3 drei Gründe, die jeder allein genügen. Kommen ein Ehemann der Mutter (Z 1) und ein anerkennender Mann (Z 2) zugleich in Betracht, sagt § 144 nicht, wer Vater ist; Abs 4 ordnet nur mehrere Fälle der Z 1. § 147 Abs 1 regelt den Fall, dass bei der Anerkennung die Vaterschaft eines anderen bereits feststeht. Das Modell prüft jede Person für sich (`istVater144`), trifft diese Entscheidung nicht und führt die Wirksamkeit des Anerkenntnisses im Fall des § 147 gesondert (`rechtswirksam147`).
* § 144 Abs 2 gilt „soweit Absatz 1 nicht anwendbar ist“. Der Wortlaut sagt nicht, ob „nicht anwendbar“ heißt, dass kein Mann nach Abs 1 Vater ist, oder dass die Person kein Mann ist. Das Modell liest es so, dass Abs 2 nur gilt, wenn nach Abs 1 kein Vater vorhanden ist (`istAndererElternteil144`).
* § 144 Abs 1 Z 1 nennt „nicht früher als 300 Tage vor der Geburt“; das Modell rechnet in Tageszahlen (`Datum.toTag`) und zählt den Tag, der genau 300 Tage vor der Geburt liegt, noch dazu (`ehe144_dreihundert_tage`). Wie Tage rückwärts vom Geburtstag gezählt werden, sagt der Wortlaut nicht; die Zählung ist eine Annahme.
* § 146 Abs 1 sagt „innerhalb von zwei Jahren ab Kenntnis von dessen Rechtswirksamkeit“; welcher Tag der letzte ist, sagt der Wortlaut nicht. Das Modell rechnet mit `Datum.plusJahre` und der dort dokumentierten Klemmregel für den 29. Februar.
* § 146 Abs 2 sagt „gehemmt“; das Modell liest die Hemmung als Verlängerung der Frist um die Dauer der Hemmung (`fristende146`) und nimmt diese Dauer in Tagen als Eingabe. Wie lange die Hemmung im Einzelfall dauert (Minderjährigkeit, Entscheidungsunfähigkeit, Ereignis im letzten Jahr), rechnet das Modell nicht.
* § 146 Abs 1 verlangt für das Widerspruchsrecht die Entscheidungsfähigkeit, Abs 2 hemmt die Frist, solange die Person nicht entscheidungsfähig ist. Beides hängt zusammen: Wer nicht entscheidungsfähig ist, kann nicht widersprechen (`widerspruchsberechtigt146`), die Frist läuft aber nicht. Ob ein entscheidungsfähiger Minderjähriger nach § 141 Abs 2 zusätzlich die Zustimmung seines gesetzlichen Vertreters braucht, sagt § 146 nicht; Abs 2 hemmt die Frist auch bei Minderjährigkeit.
* § 147 Abs 1 sagt „erst rechtswirksam, sobald“, Abs 2 „jedoch rechtswirksam, wenn“. Das Modell liest beides zusammen als Gleichwertigkeit: Das Anerkenntnis ist rechtswirksam genau dann, wenn die Nichtvaterschaft des anderen festgestellt ist oder die Voraussetzungen des Abs 2 vorliegen (`rechtswirksam147_gdw`).

## Befunde

* **§ 144: Vater (Abs 1) ist der Mann, der mit der Mutter bei der Geburt verheiratet oder verpartnert ist oder als Ehemann oder Partner nicht früher als 300 Tage vor der Geburt verstorben ist, oder der die Vaterschaft anerkannt hat, oder dessen Vaterschaft gerichtlich festgestellt ist; der andere Elternteil (Abs 2) entsprechend, wenn es keinen Vater nach Abs 1 gibt (`vater144_gdw`, `ehe144_dreihundert_tage`, `andererElternteil144_nur_ohne_vater`); bei mehreren Ehen gilt die zuletzt geschlossene (`vorrang144_gegenseitig`, `vorrang144_gleicher_tag`).**
* **§ 145: Das Anerkenntnis erfordert persönliche Erklärung in inländischer öffentlicher oder öffentlich-beglaubigter Urkunde und wirkt ab dem Tag der Erklärung, wenn die Urkunde dem Standesbeamten zukommt (`formgerecht145_gdw`, `wirkungsbeginn145_gdw`, `wirkungsbeginn145_ohne_standesbeamten_keine_aussage`).**
* **§ 146: Widerspruch kann nur eine entscheidungsfähige, lebende Person erheben, und zwar bis zum Ende von zwei Jahren ab Kenntnis, verlängert um die Dauer der Hemmung (`widerspruchsberechtigt146_gdw`, `widerspruchRechtzeitig146_gdw`, `fristende146_ohne_hemmung`, `hemmung146_verlaengert`, `widerspruchRechtzeitig146_beispiele`).**
* **§ 147: Steht die Vaterschaft eines anderen fest, ist das Anerkenntnis rechtswirksam, wenn die Nichtvaterschaft des anderen festgestellt ist oder das Kind zustimmt und, wenn es minderjährig ist, die entscheidungsfähige Mutter den Anerkennenden bezeichnet; die Mutter kann widersprechen, wenn sie ihn nicht bezeichnet hat (`rechtswirksam147_gdw`, `rechtswirksam147_nichtvaterschaft_genuegt`, `rechtswirksam147_ohne_zustimmung_nein`, `rechtswirksam147_minderjaehrig_ohne_mutter_nein`, `widerspruch147_mutter_gdw`, `widerspruch147_mutter_bezeichnet_nein`, `wirkungsbeginn147_gdw`).**

**Annahmen:** (1) Alle Tatsachen sind Eingaben ohne Voreinstellung; die Entscheidungsfähigkeit ist eine Wertung (`ja`, `nein`, `offen`). (2) Daten sind gültige Kalendertage ab dem 1. 1. 2000, weil `Datum.toTag` erst ab diesem Jahr rechnet; für Geburten davor ist das Modell nicht gedacht. (3) „Verheiratet oder in eingetragener Partnerschaft verbunden“ ist eine Tatsache der Eingabe; das Modell unterscheidet den Mann, die Frau und die andere Person in Abs 1 und 2 nur dadurch, dass Abs 2 nur ohne Vater nach Abs 1 gilt. (4) Das Ende der Zweijahresfrist ist der Tag, den `Datum.plusJahre` liefert. Die Hemmung verlängert die Frist um die Eingabe in Tagen. (5) Der Todestag des Ehemannes oder Partners wird mit der Geburt über Tageszahlen verglichen; ein Tod nach der Geburt ist durch die Ehe bei der Geburt abgedeckt.

## Nicht modelliert

* § 144: sinngemäße Anwendung auf den anderen Elternteil (Abs 3), was ein „anderer Elternteil“ im Einzelnen ist, Zeitpunkt der Geburt bei Mehrlingen, die biologische Abstammung (RS0143738), Bindung gegenüber jedermann und Vorfragen (RS0128912), Verhältnis mehrerer Gründe der Z 1 bis 3 untereinander (siehe Wortlautfragen).
* § 145: genauer Inhalt des Anerkenntnisses (Abs 2 ist eine Sollvorschrift), Zustimmungen (Abs 3), Prüfung eines „Nichtanerkenntnisses“ als Vorfrage (RS0130561).
* § 146: Dauer der Hemmung im Einzelfall und das Verfahren des Widerspruchs bei Gericht.
* § 147: Vertretung des minderjährigen Kindes bei der Zustimmung durch den Kinder- und Jugendhilfeträger (Abs 4), Verfahren des Widerspruchs, Rechtsprechung zum früheren Recht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 144–147 ABGB, OGH RS0143738, RS0128912, RS0130561 | `vater144_gdw`, `ehe144_dreihundert_tage`, `widerspruchRechtzeitig146_gdw`, `rechtswirksam147_gdw`

namespace AustrianLawLean.ABGB.VaterschaftAnerkenntnis

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Vater und anderer Elternteil (§ 144 ABGB) -/

/-- Die Person, die als Vater (Abs 1) oder anderer Elternteil (Abs 2) in Betracht kommt. Keine Voreinstellungen. -/
structure Kandidat144 where
  /-- Sie ist mit der Mutter im Zeitpunkt der Geburt verheiratet oder in eingetragener Partnerschaft verbunden. -/
  verbundenBeiGeburt : Bool
  /-- Sie ist als Ehemann, Ehepartner oder eingetragener Partner der Mutter an diesem Tag verstorben. -/
  verstorbenAm : Option Datum
  /-- Sie hat die Vaterschaft oder Elternschaft anerkannt. -/
  anerkannt : Bool
  /-- Ihre Vaterschaft oder Elternschaft ist gerichtlich festgestellt. -/
  gerichtlichFestgestellt : Bool
  deriving DecidableEq, Repr

/-- § 144 Abs 1 Z 1 und Abs 2 Z 1: Die Person ist bei der Geburt mit der Mutter verheiratet oder verpartnert oder ist nicht früher als 300 Tage vor der Geburt verstorben. -/
def Kandidat144.ehe (geburt : Datum) (k : Kandidat144) : Bool :=
  k.verbundenBeiGeburt ||
    match k.verstorbenAm with
    | some t => decide (geburt.toTag ≤ t.toTag + 300)
    | none => false

/-- § 144 Abs 1: Vater ist der Mann, der nach Z 1 bis 3 verbunden, anerkennend oder gerichtlich festgestellt ist. -/
def Kandidat144.istVater (geburt : Datum) (k : Kandidat144) : Bool :=
  k.ehe geburt || k.anerkannt || k.gerichtlichFestgestellt

/-- § 144 Abs 2: Soweit Abs 1 nicht anwendbar ist (hier: es gibt keinen Vater nach Abs 1), ist anderer Elternteil, wer nach Z 1 bis 3 in Betracht kommt. -/
def Kandidat144.istAndererElternteil (geburt : Datum) (vaterVorhanden : Bool) (k : Kandidat144) : Bool :=
  !vaterVorhanden && (k.ehe geburt || k.anerkannt || k.gerichtlichFestgestellt)

/-- **Befund (§ 144 Abs 1):** Vater ist genau dann, wer bei der Geburt verbunden oder rechtzeitig verstorben ist, oder anerkannt hat, oder gerichtlich festgestellt ist. -/
theorem vater144_gdw (geburt : Datum) (k : Kandidat144) :
    k.istVater geburt = true ↔ k.ehe geburt = true ∨ k.anerkannt = true ∨ k.gerichtlichFestgestellt = true := by
  simp [Kandidat144.istVater, Bool.or_eq_true, or_assoc]

/-- **Befund (§ 144 Abs 1 Z 1):** Wer nicht bei der Geburt verbunden ist, aber als Ehemann oder Partner der Mutter verstorben ist, gilt genau dann, wenn er nicht früher als 300 Tage vor der Geburt verstorben ist. -/
theorem ehe144_dreihundert_tage (geburt t : Datum) (a g : Bool) :
    (Kandidat144.mk false (some t) a g).ehe geburt = true ↔ geburt.toTag ≤ t.toTag + 300 := by
  simp [Kandidat144.ehe]

/-- **Befund (§ 144 Abs 2):** Gibt es einen Vater nach Abs 1, ist niemand anderer Elternteil nach Abs 2. -/
theorem andererElternteil144_nur_ohne_vater (geburt : Datum) (k : Kandidat144) :
    k.istAndererElternteil geburt true = false := by
  simp [Kandidat144.istAndererElternteil]

/-- **Befund (§ 144 Abs 2):** Gibt es keinen Vater, ist die Person anderer Elternteil, wenn sie dieselben Gründe wie in Abs 1 erfüllt. -/
theorem andererElternteil144_ohne_vater (geburt : Datum) (k : Kandidat144) :
    k.istAndererElternteil geburt false = k.istVater geburt := by
  simp [Kandidat144.istAndererElternteil, Kandidat144.istVater]

/-- § 144 Abs 4: Kommen mehrere Personen nach Abs 1 Z 1 oder Abs 2 Z 1 in Betracht, ist Vater oder anderer Elternteil, wer mit der Mutter zuletzt die Ehe geschlossen oder
    die eingetragene Partnerschaft begründet hat. `some true`: die Person mit dem Tag `a` hat Vorrang vor der mit dem Tag `b`; bei gleichem Tag sagt Abs 4 nichts. -/
def vorrang144 (a b : Datum) : Option Bool :=
  if b.toTag < a.toTag then some true else if a.toTag < b.toTag then some false else none

/-- **Befund (§ 144 Abs 4):** Hat die erste Person Vorrang vor der zweiten, hat die zweite keinen vor der ersten. -/
theorem vorrang144_gegenseitig (a b : Datum) : vorrang144 a b = some true ↔ vorrang144 b a = some false := by
  unfold vorrang144
  split <;> split <;> simp <;> omega

/-- **Befund (§ 144 Abs 4):** Wurden beide Ehen am selben Tag geschlossen, sagt Abs 4 nichts. -/
theorem vorrang144_gleicher_tag (a b : Datum) (h : a.toTag = b.toTag) : vorrang144 a b = none := by
  simp [vorrang144, h]

/-- Beispiel einer Geburt am 28. 10. 2025. -/
def geburtBeispiel : Datum := ⟨2025, 10, 28⟩

/-- Beispiele (alle Ausgänge): Ehe bei der Geburt, Tod genau 300 Tage vor der Geburt (am 1. 1. 2025), Tod 301 Tage vorher, Anerkenntnis, gerichtliche Feststellung, kein Grund,
    anderer Elternteil mit und ohne Vater, Vorrang. -/
theorem vater144_beispiele :
    (Kandidat144.mk true none false false).istVater geburtBeispiel = true ∧
    (Kandidat144.mk false (some ⟨2025, 1, 1⟩) false false).istVater geburtBeispiel = true ∧
    (Kandidat144.mk false (some ⟨2024, 12, 31⟩) false false).istVater geburtBeispiel = false ∧
    (Kandidat144.mk false none true false).istVater geburtBeispiel = true ∧
    (Kandidat144.mk false none false true).istVater geburtBeispiel = true ∧
    (Kandidat144.mk false none false false).istVater geburtBeispiel = false ∧
    (Kandidat144.mk true none false false).istAndererElternteil geburtBeispiel false = true ∧
    (Kandidat144.mk true none false false).istAndererElternteil geburtBeispiel true = false ∧
    vorrang144 ⟨2020, 5, 1⟩ ⟨2018, 5, 1⟩ = some true ∧ vorrang144 ⟨2018, 5, 1⟩ ⟨2020, 5, 1⟩ = some false ∧
    vorrang144 ⟨2020, 5, 1⟩ ⟨2020, 5, 1⟩ = none := by
  decide

/-! ## Anerkenntnis (§ 145 ABGB) -/

/-- § 145 Abs 1 Satz 1 (und Abs 3 für Zustimmungen): Anerkannt wird durch persönliche Erklärung in inländischer öffentlicher oder öffentlich-beglaubigter Urkunde. -/
def formgerecht145 (persoenlich inlaendischeUrkunde : Bool) : Bool :=
  persoenlich && inlaendischeUrkunde

/-- Die Erklärung des Anerkennenden (§ 145). Keine Voreinstellungen. -/
structure Erklaerung145 where
  /-- Die Erklärung ist persönlich abgegeben. -/
  persoenlich : Bool
  /-- Sie ist in inländischer öffentlicher oder öffentlich-beglaubigter Urkunde abgegeben. -/
  inlaendischeUrkunde : Bool
  /-- Die Urkunde oder ihre öffentlich-beglaubigte Abschrift kommt dem Standesbeamten zu. -/
  beimStandesbeamten : Bool
  /-- Der Tag der Erklärung. -/
  erklaerungstag : Datum
  deriving DecidableEq, Repr

/-- § 145 Abs 1 Satz 2: Das Anerkenntnis wirkt ab dem Zeitpunkt der Erklärung, sofern die Urkunde dem Standesbeamten zukommt. Fehlt die Form oder kommt die Urkunde nicht
    zu, sagt der Satz über den Wirkungsbeginn nichts (`none`). -/
def Erklaerung145.wirkungsbeginn (e : Erklaerung145) : Option Datum :=
  if formgerecht145 e.persoenlich e.inlaendischeUrkunde && e.beimStandesbeamten then some e.erklaerungstag else none

/-- **Befund (§ 145 Abs 1 Satz 1):** Die Form ist gewahrt genau dann, wenn die Erklärung persönlich und in inländischer Urkunde abgegeben ist. -/
theorem formgerecht145_gdw (p u : Bool) : formgerecht145 p u = true ↔ p = true ∧ u = true := by
  simp [formgerecht145]

/-- **Befund (§ 145 Abs 1 Satz 2):** Der Wirkungsbeginn ist der Tag der Erklärung genau dann, wenn die Form gewahrt ist und die Urkunde dem Standesbeamten zukommt. -/
theorem wirkungsbeginn145_gdw (e : Erklaerung145) (d : Datum) :
    e.wirkungsbeginn = some d ↔
      e.persoenlich = true ∧ e.inlaendischeUrkunde = true ∧ e.beimStandesbeamten = true ∧ d = e.erklaerungstag := by
  obtain ⟨p, u, b, t⟩ := e
  cases p <;> cases u <;> cases b <;> simp [Erklaerung145.wirkungsbeginn, formgerecht145, eq_comm]

/-- **Befund (§ 145 Abs 1 Satz 2):** Kommt die Urkunde dem Standesbeamten nicht zu, sagt der Satz über den Wirkungsbeginn nichts. -/
theorem wirkungsbeginn145_ohne_standesbeamten_keine_aussage (p u : Bool) (t : Datum) :
    (Erklaerung145.mk p u false t).wirkungsbeginn = none := by
  simp [Erklaerung145.wirkungsbeginn]

/-- Beispiele (alle Ausgänge): Wirkung ab dem Tag der Erklärung, ohne Zugang, ohne Form. -/
theorem wirkungsbeginn145_beispiele :
    (Erklaerung145.mk true true true ⟨2026, 3, 5⟩).wirkungsbeginn = some ⟨2026, 3, 5⟩ ∧
    (Erklaerung145.mk true true false ⟨2026, 3, 5⟩).wirkungsbeginn = none ∧
    (Erklaerung145.mk false true true ⟨2026, 3, 5⟩).wirkungsbeginn = none ∧
    (Erklaerung145.mk true false true ⟨2026, 3, 5⟩).wirkungsbeginn = none := by
  decide

/-! ## Widerspruch gegen das Anerkenntnis (§ 146 ABGB) -/

/-- § 146 Abs 1: Das Kind oder die Mutter können widersprechen, sofern sie entscheidungsfähig sowie am Leben sind. -/
def widerspruchsberechtigt146 (amLeben : Bool) (entscheidungsfaehig : Wertung) : Wertung :=
  und (ofBool amLeben) entscheidungsfaehig

/-- § 146: Die Zweijahresfrist ab Kenntnis von der Rechtswirksamkeit, gerechnet als Tageszahl des letzten Tages; die Hemmung (Abs 2) verlängert sie um ihre Dauer in Tagen. -/
def fristende146 (kenntnis : Datum) (gehemmteTage : Nat) : Nat :=
  (kenntnis.plusJahre 2).toTag + gehemmteTage

/-- § 146: Der Widerspruch ist rechtzeitig, wenn er spätestens am letzten Tag der Frist erhoben wird. -/
def widerspruchRechtzeitig146 (kenntnis : Datum) (gehemmteTage : Nat) (erhoben : Datum) : Bool :=
  decide (erhoben.toTag ≤ fristende146 kenntnis gehemmteTage)

/-- **Befund (§ 146 Abs 1):** Berechtigt ist genau, wer am Leben und entscheidungsfähig ist. -/
theorem widerspruchsberechtigt146_gdw (l : Bool) (e : Wertung) :
    widerspruchsberechtigt146 l e = ja ↔ l = true ∧ e = ja := by
  cases l <;> cases e <;> decide

/-- **Befund (§ 146 Abs 1):** Der Widerspruch ist genau dann rechtzeitig, wenn er nicht nach dem letzten Tag der Frist erhoben wird. -/
theorem widerspruchRechtzeitig146_gdw (k : Datum) (h : Nat) (e : Datum) :
    widerspruchRechtzeitig146 k h e = true ↔ e.toTag ≤ (k.plusJahre 2).toTag + h := by
  unfold widerspruchRechtzeitig146 fristende146
  exact ⟨of_decide_eq_true, decide_eq_true⟩

/-- **Befund (§ 146 Abs 1):** Ohne Hemmung endet die Frist am Tag, den `Datum.plusJahre` zwei Jahre nach der Kenntnis liefert. -/
theorem fristende146_ohne_hemmung (k : Datum) : fristende146 k 0 = (k.plusJahre 2).toTag := by
  simp [fristende146]

/-- **Befund (§ 146 Abs 2):** Je länger die Hemmung dauert, desto länger bleibt der Widerspruch rechtzeitig. -/
theorem hemmung146_verlaengert (k : Datum) (h h' : Nat) (e : Datum) (hh : h ≤ h')
    (r : widerspruchRechtzeitig146 k h e = true) : widerspruchRechtzeitig146 k h' e = true := by
  unfold widerspruchRechtzeitig146 fristende146 at r ⊢
  have r' := of_decide_eq_true r
  exact decide_eq_true (by omega)

/-- Beispiele (alle Ausgänge): Kenntnis am 10. 3. 2025, Widerspruch am letzten Tag und am Tag danach, mit 30 Tagen Hemmung, Klemmregel bei Kenntnis am 29. 2. 2024. -/
theorem widerspruchRechtzeitig146_beispiele :
    widerspruchRechtzeitig146 ⟨2025, 3, 10⟩ 0 ⟨2027, 3, 10⟩ = true ∧
    widerspruchRechtzeitig146 ⟨2025, 3, 10⟩ 0 ⟨2027, 3, 11⟩ = false ∧
    widerspruchRechtzeitig146 ⟨2025, 3, 10⟩ 30 ⟨2027, 4, 9⟩ = true ∧
    widerspruchRechtzeitig146 ⟨2025, 3, 10⟩ 30 ⟨2027, 4, 10⟩ = false ∧
    widerspruchRechtzeitig146 ⟨2024, 2, 29⟩ 0 ⟨2026, 2, 28⟩ = true ∧
    widerspruchRechtzeitig146 ⟨2024, 2, 29⟩ 0 ⟨2026, 3, 1⟩ = false := by
  decide

/-! ## Anerkenntnis bei feststehender Vaterschaft eines anderen (§ 147 ABGB) -/

/-- Das Anerkenntnis, wenn bei der Anerkennung die Vaterschaft eines anderen Mannes feststeht (§ 147 Abs 1 und 2). Keine Voreinstellungen. -/
structure Anerkenntnis147 where
  /-- Mit allgemein verbindlicher Wirkung ist festgestellt, dass der andere Mann nicht der Vater ist. -/
  nichtvaterschaftFestgestellt : Bool
  /-- Das Kind stimmt dem Anerkenntnis in öffentlicher oder öffentlich beglaubigter Urkunde zu. -/
  kindStimmtZu : Bool
  /-- Das Kind ist minderjährig. -/
  kindMinderjaehrig : Bool
  /-- Die Mutter bezeichnet den Anerkennenden in der genannten Form selbst als Vater. -/
  mutterBezeichnetAlsVater : Bool
  /-- Die Mutter ist entscheidungsfähig (Wertung). -/
  mutterEntscheidungsfaehig : Wertung
  deriving DecidableEq, Repr

/-- § 147 Abs 2 Satz 1 und 2: Das Kind stimmt zu und, wenn es minderjährig ist, bezeichnet die entscheidungsfähige Mutter den Anerkennenden als Vater. -/
def Anerkenntnis147.zustimmungsweg (a : Anerkenntnis147) : Wertung :=
  und (ofBool a.kindStimmtZu)
    (if a.kindMinderjaehrig then und (ofBool a.mutterBezeichnetAlsVater) a.mutterEntscheidungsfaehig else ja)

/-- § 147 Abs 1 und 2: Das Anerkenntnis wird rechtswirksam, wenn die Nichtvaterschaft des anderen Mannes festgestellt ist oder der Zustimmungsweg des Abs 2 offensteht. -/
def Anerkenntnis147.rechtswirksam (a : Anerkenntnis147) : Wertung :=
  oder (ofBool a.nichtvaterschaftFestgestellt) a.zustimmungsweg

/-- **Befund (§ 147 Abs 1 und 2):** Das Anerkenntnis ist rechtswirksam genau dann, wenn die Nichtvaterschaft des anderen festgestellt ist oder das Kind zustimmt und, falls es
    minderjährig ist, die entscheidungsfähige Mutter den Anerkennenden bezeichnet. -/
theorem rechtswirksam147_gdw (a : Anerkenntnis147) :
    a.rechtswirksam = ja ↔ a.nichtvaterschaftFestgestellt = true ∨
      (a.kindStimmtZu = true ∧ (a.kindMinderjaehrig = false ∨ (a.mutterBezeichnetAlsVater = true ∧ a.mutterEntscheidungsfaehig = ja))) := by
  obtain ⟨n, z, m, b, e⟩ := a
  cases n <;> cases z <;> cases m <;> cases b <;> cases e <;>
    simp [Anerkenntnis147.rechtswirksam, Anerkenntnis147.zustimmungsweg, oder, und, ofBool]

/-- **Befund (§ 147 Abs 1):** Ist die Nichtvaterschaft des anderen Mannes festgestellt, ist das Anerkenntnis rechtswirksam. -/
theorem rechtswirksam147_nichtvaterschaft_genuegt (z m b : Bool) (e : Wertung) :
    (Anerkenntnis147.mk true z m b e).rechtswirksam = ja := by
  cases z <;> cases m <;> cases b <;> cases e <;> rfl

/-- **Befund (§ 147 Abs 1 und 2):** Ohne festgestellte Nichtvaterschaft und ohne Zustimmung des Kindes ist das Anerkenntnis nicht rechtswirksam. -/
theorem rechtswirksam147_ohne_zustimmung_nein (m b : Bool) (e : Wertung) :
    (Anerkenntnis147.mk false false m b e).rechtswirksam = nein := by
  cases m <;> cases b <;> cases e <;> rfl

/-- **Befund (§ 147 Abs 2 Satz 2):** Ist das Kind minderjährig und bezeichnet die Mutter den Anerkennenden nicht als Vater, genügt die Zustimmung des Kindes nicht. -/
theorem rechtswirksam147_minderjaehrig_ohne_mutter_nein (e : Wertung) :
    (Anerkenntnis147.mk false true true false e).rechtswirksam = nein := by
  cases e <;> rfl

/-- § 147 Abs 3: Die Mutter kann widersprechen, sofern sie entscheidungsfähig sowie am Leben ist und den Anerkennenden nicht nach Abs 2 als Vater bezeichnet hat. -/
def widerspruch147Mutter (amLeben bezeichnet : Bool) (entscheidungsfaehig : Wertung) : Wertung :=
  und (ofBool (amLeben && !bezeichnet)) entscheidungsfaehig

/-- **Befund (§ 147 Abs 3):** Die Mutter kann genau dann widersprechen, wenn sie lebt, entscheidungsfähig ist und den Anerkennenden nicht bezeichnet hat. -/
theorem widerspruch147_mutter_gdw (l b : Bool) (e : Wertung) :
    widerspruch147Mutter l b e = ja ↔ l = true ∧ b = false ∧ e = ja := by
  cases l <;> cases b <;> cases e <;> decide

/-- **Befund (§ 147 Abs 3):** Hat die Mutter den Anerkennenden als Vater bezeichnet, kann sie nicht widersprechen. -/
theorem widerspruch147_mutter_bezeichnet_nein (l : Bool) (e : Wertung) : widerspruch147Mutter l true e = nein := by
  cases l <;> cases e <;> rfl

/-- § 147 Abs 2 Satz 3: Das Anerkenntnis wirkt ab dem Zeitpunkt seiner Erklärung, sofern die Urkunden über die Erklärung, die Zustimmung und, falls erforderlich, die Bezeichnung
    als Vater dem Standesbeamten zukommen. Sonst sagt der Satz nichts (`none`). -/
def wirkungsbeginn147 (erklaerung : Datum) (alleUrkundenBeimStandesbeamten : Bool) : Option Datum :=
  if alleUrkundenBeimStandesbeamten then some erklaerung else none

/-- **Befund (§ 147 Abs 2 Satz 3):** Der Wirkungsbeginn ist der Tag der Erklärung genau dann, wenn alle Urkunden dem Standesbeamten zukommen. -/
theorem wirkungsbeginn147_gdw (t d : Datum) (b : Bool) : wirkungsbeginn147 t b = some d ↔ b = true ∧ d = t := by
  cases b <;> simp [wirkungsbeginn147, eq_comm]

/-- Beispiele (alle Ausgänge) zu § 147: Nichtvaterschaft festgestellt, Zustimmung des volljährigen Kindes, minderjähriges Kind mit und ohne Bezeichnung durch die Mutter,
    Mutter mit offener Entscheidungsfähigkeit, Widerspruch der Mutter. -/
theorem anerkenntnis147_beispiele :
    (Anerkenntnis147.mk true false false false nein).rechtswirksam = ja ∧
    (Anerkenntnis147.mk false true false false nein).rechtswirksam = ja ∧
    (Anerkenntnis147.mk false true true true ja).rechtswirksam = ja ∧
    (Anerkenntnis147.mk false true true false ja).rechtswirksam = nein ∧
    (Anerkenntnis147.mk false true true true offen).rechtswirksam = offen ∧
    (Anerkenntnis147.mk false true true true nein).rechtswirksam = nein ∧
    widerspruch147Mutter true false ja = ja ∧ widerspruch147Mutter false false ja = nein ∧
    widerspruch147Mutter true false offen = offen := by
  decide

end AustrianLawLean.ABGB.VaterschaftAnerkenntnis
