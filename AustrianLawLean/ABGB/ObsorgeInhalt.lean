import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.Geschaeftsfaehigkeit

/-!
# Inhalt der Obsorge: Pflege und Erziehung, Aufenthalt und Wohnort, Sterilisationsverbot (§§ 158 bis 163 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 158 (`NOR40192985`), § 159 (`NOR40146754`), § 160 (`NOR40146755`), § 161 (`NOR40146756`), § 162 (`NOR40146757`), § 163 (`NOR40146758`). Wer mit der Obsorge betraut ist, regeln §§ 177 bis 181 (`ABGB.Obsorge`); die Vermögensverwaltung (§ 164) und die Vertretung (§ 167) stehen in `KindVermoegen` und `KindVertretung`.

Zitate:
* **§ 158 Abs 1 ABGB:** „Wer mit der Obsorge für ein minderjähriges Kind betraut ist, hat es zu pflegen und zu erziehen, sein Vermögen zu verwalten und es in diesen sowie allen anderen Angelegenheiten zu vertreten; Pflege und Erziehung sowie die Vermögensverwaltung umfassen auch die gesetzliche Vertretung in diesen Bereichen.“
* **§ 158 Abs 2 ABGB:** „Solange ein Elternteil minderjährig ist, hat er nicht das Recht und die Pflicht, das Vermögen des Kindes zu verwalten und das Kind zu vertreten. Ein volljähriger Elternteil muss, um sein Kind vertreten und dessen Vermögen verwalten zu können, über jene Entscheidungsfähigkeit verfügen, die ein Handeln in eigenen Angelegenheiten erfordert; § 181 ist sinngemäß anzuwenden.“
* **§ 159 ABGB (Wohlverhaltensgebot):** „Bei Ausübung der Rechte und Erfüllung der Pflichten nach diesem Hauptstück ist zur Wahrung des Kindeswohls alles zu unterlassen, was das Verhältnis des Minderjährigen zu anderen Personen, denen nach diesem Hauptstück das Kind betreffende Rechte und Pflichten zukommen, beeinträchtigt oder die Wahrnehmung von deren Aufgaben erschwert.“
* **§ 160 Abs 1 ABGB:** „Die Pflege des minderjährigen Kindes umfasst besonders die Wahrnehmung des körperlichen Wohles und der Gesundheit sowie die unmittelbare Aufsicht, die Erziehung besonders die Entfaltung der körperlichen, geistigen, seelischen und sittlichen Kräfte, die Förderung der Anlagen, Fähigkeiten, Neigungen und Entwicklungsmöglichkeiten des Kindes sowie dessen Ausbildung in Schule und Beruf.“
* **§ 160 Abs 2 und 3 ABGB:** „Das Ausmaß der Pflege und Erziehung richtet sich nach den Lebensverhältnissen der Eltern.“ „Die Eltern haben in Angelegenheiten der Pflege und Erziehung auch auf den Willen des Kindes Bedacht zu nehmen, soweit dem nicht dessen Wohl oder ihre Lebensverhältnisse entgegenstehen. Der Wille des Kindes ist umso maßgeblicher, je mehr es den Grund und die Bedeutung einer Maßnahme einzusehen und seinen Willen nach dieser Einsicht zu bestimmen vermag.“
* **§ 161 ABGB:** „Das minderjährige Kind hat die Anordnungen der Eltern zu befolgen. Die Eltern haben bei ihren Anordnungen und deren Durchsetzung auf Alter, Entwicklung und Persönlichkeit des Kindes Bedacht zu nehmen.“
* **§ 162 Abs 1 ABGB:** „Soweit die Pflege und Erziehung es erfordern, hat der hierzu berechtigte Elternteil auch das Recht, den Aufenthalt des Kindes zu bestimmen. Hält sich das Kind woanders auf, so haben die Behörden und Organe des öffentlichen Sicherheitsdienstes auf Ersuchen eines berechtigten Elternteils bei der Ermittlung des Aufenthalts, notfalls auch bei der Zurückholung des Kindes mitzuwirken.“
* **§ 162 Abs 2 ABGB:** „Haben die Eltern vereinbart oder das Gericht bestimmt, welcher der obsorgeberechtigten Elternteile das Kind hauptsächlich in seinem Haushalt betreuen soll, so hat dieser Elternteil das alleinige Recht, den Wohnort des Kindes zu bestimmen.“
* **§ 162 Abs 3 ABGB:** „Ist nicht festgelegt, in wessen Haushalt das Kind hauptsächlich betreut werden soll, so darf der Wohnort des Kindes nur mit Zustimmung beider Elternteile oder Genehmigung des Gerichts in das Ausland verlegt werden. Das Gericht hat bei der Entscheidung über die Genehmigung sowohl das Kindeswohl zu beachten als auch die Rechte der Eltern auf Schutz vor Gewalt, Freizügigkeit und Berufsfreiheit zu berücksichtigen.“
* **§ 163 ABGB:** „Weder ein minderjähriges Kind noch die Eltern können in eine medizinische Maßnahme, die eine dauernde Fortpflanzungsunfähigkeit des minderjährigen Kindes zum Ziel hat, einwilligen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026 (Justiz, mit Text): `ris.py judikatur "ABGB §158"` (17 Treffer), `§159` (14), `§160` (1), `§161` (34), `§162` (11), `§163` (253); je die ersten zehn gelesen. Treffer zu § 161 und § 163 (und die meisten zu § 158) betreffen die gleichnumerierten Paragraphen der Fassung vor 2013 (Legitimation, Vaterschaftsvermutung, Obsorge nach altem Recht) und sind nicht verwertet. Nicht abgefragt: VwGH, VfGH.
* **OGH RS0143791** (5Ob52/26x, 16. 6. 2026, `ECLI:AT:OGH0002:2026:RS0143791`, § 162 Abs 2): »Nach § 162 Abs 2 ABGB idF KindNamRÄG 2013, BGBl I 2013/15, hat bei gemeinsamer Obsorge zwar jener Elternteil, in dessen Haushalt das Kind hauptsächlich betreut wird, das alleinige Recht, den Wohnort des Kindes zu bestimmen. Dieser Domizilelternteil hat sich aber im Hinblick auf das Einvernehmlichkeitsgebot des § 137 Abs 2 ABGB um eine Zustimmung des anderen Elternteils zu bemühen und bei Ablehnung nach § 189 Abs 1 letzter Satz und Abs 5 ABGB dessen Äußerung zu berücksichtigen, wenn dies dem Wohl des Kindes besser entspricht.« Siehe Spannungen.
* **OGH RS0134332** (4Ob6/23w, 28. 2. 2023, `ECLI:AT:OGH0002:2023:RS0134332`, §§ 162, 177 Abs 4): »Seit dem KindNamRÄG 2013 steht das Aufenthaltsbestimmungsrecht bei gemeinsamer Obsorge beider Eltern nicht mehr primär dem Domizilelternteil zu.«
* **OGH RS0133521** (6Ob52/21x, 25. 3. 2021, `ECLI:AT:OGH0002:2021:RS0133521`, § 162 Abs 3): »§ 162 Abs 3 ABGB verbietet ausdrücklich die Verlegung des Wohnorts des Kindes in das Ausland ohne Zustimmung beider Elternteile oder des Gerichts. Nach einhelliger Lehre und Rechtsprechung wird das Aufenthaltsbestimmungsrecht durch ein Zurückholungsrecht ergänzt.«
* **OGH RS0130737** (8Ob146/15a, 28. 2. 2023, `ECLI:AT:OGH0002:2016:RS0130737`, §§ 162 Abs 1, 189 Abs 1 Z 2): ‚Im Rahmen des Aufenthaltsbestimmungsrechts kommt dem obsorgeberechtigten Elternteil auch die Disposition über die Reisedokumente des Kindes zu. Das Aufenthaltsbestimmungsrecht schließt die Berechtigung mit ein, die Reisedokumente für das Kind innezuhaben.‘ Der weitere Text betrifft Auslandsreisen und Alltagsentscheidungen des betreuenden Elternteils (nicht modelliert).
* **OGH RS0127236** (5Ob41/11g, 18. 12. 2025, `ECLI:AT:OGH0002:2011:RS0127236`; die Normenzeile nennt § 159 idF KindNamRÄG 2013, der Text zählt § 145b der früheren Fassung): ‚Bei Ausübung der Rechte und Erfüllung seiner Pflichten hat der betreffende Elternteil nach § 145b ABGB zur Wahrung des Kindeswohls alles zu unterlassen, was das Verhältnis des Minderjährigen zu anderen Personen, denen das Kind betreffende Rechte und Pflichten zukommen, beeinträchtigt oder die Wahrnehmung von deren Aufgaben erschwert (Wohlverhaltensgebot). Aus dieser Regelung folgt die Pflicht eines Elternteils, das gemeinsame Kind nicht gegenüber dem anderen Elternteil zu vereinnahmen.‘ Der Rechtssatz leitet bei Gefährdung des Kindeswohls gerichtliche Maßnahmen bis zum Entzug der Obsorge her (Wertung, nicht modelliert).
* **OGH RS0126872** (4Ob8/11x, 15. 12. 2022, `ECLI:AT:OGH0002:2011:RS0126872`, § 159 idF KindNamRÄG 2013): »Eine schuldhafte Verletzung dieser Pflicht kann zu Schadenersatzansprüchen führen, etwa zu einer Ersatzpflicht hinsichtlich der Kosten eines Besuchsrechtsverfahrens oder zu Schmerzengeldansprüchen bei einer dadurch verursachten Gesundheitsbeeinträchtigung mit Krankheitswert.« Die Beweislast trage der klagende Elternteil (nicht modelliert).
* **OGH RS0120370** (6Ob215/05v, `ECLI:AT:OGH0002:2005:RS0120370`, § 160 idF KindNamRÄG 2013 und § 184): zu den Pflegeeltern, siehe `ObsorgePflegeeltern`.

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder als Annahme führt:**
* § 158 Abs 1 lässt die „Pflege und Erziehung“ die gesetzliche Vertretung „in diesen Bereichen“ umfassen; § 158 Abs 2 Satz 1 nimmt dem minderjährigen Elternteil „das Kind zu vertreten“ ohne Einschränkung auf die Vermögensverwaltung. Das Modell folgt Abs 2: Der minderjährige Elternteil pflegt und erzieht, vertritt aber nicht (`minderjaehriger_elternteil`); ob das auch die Vertretung in Angelegenheiten der Pflege und Erziehung ausschließt, sagt der Wortlaut nicht ausdrücklich.
* § 162 Abs 3 regelt die Verlegung ins Ausland nur für den Fall, dass „nicht festgelegt“ ist, in wessen Haushalt das Kind hauptsächlich betreut wird. Für den festgelegten Haushalt gilt nach dem Wortlaut Abs 2 (alleiniges Recht des Domizilelternteils); das Modell schließt daraus, dass Abs 3 dort nicht anzuwenden ist; ein Gericht hat dazu im gelesenen Material nichts gesagt.
* § 162 Abs 1: „Soweit die Pflege und Erziehung es erfordern“ ist ein unbestimmter Begriff; das Modell führt ihn als Tatsache.
* § 163 spricht von einer Maßnahme, die die Fortpflanzungsunfähigkeit „zum Ziel hat“; eine Behandlung, die sie nur als Nebenfolge hat, ist nach dem Wortlaut nicht erfasst; das Modell unterscheidet das (`sterilisation_nebenfolge_nicht_erfasst`).
* § 160 Abs 3: „Bedacht nehmen“ ist keine Pflicht, dem Willen zu folgen; das Modell führt nur, ob der Wille zu berücksichtigen ist (`wille_zu_beruecksichtigen_gdw`).

### Der Domizilelternteil bestimmt den Wohnort allein, soll sich aber um die Zustimmung des anderen bemühen
**Art:** Ergänzung

**Wortlaut:** § 162 Abs 2 „Haben die Eltern vereinbart oder das Gericht bestimmt, welcher der obsorgeberechtigten Elternteile das Kind hauptsächlich in seinem Haushalt betreuen soll, so hat dieser Elternteil das alleinige Recht, den Wohnort des Kindes zu bestimmen.“ (`NOR40146757`)

**Rechtsprechung:** OGH RS0143791 (5Ob52/26x, `ECLI:AT:OGH0002:2026:RS0143791`): »Dieser Domizilelternteil hat sich aber im Hinblick auf das Einvernehmlichkeitsgebot des § 137 Abs 2 ABGB um eine Zustimmung des anderen Elternteils zu bemühen und bei Ablehnung nach § 189 Abs 1 letzter Satz und Abs 5 ABGB dessen Äußerung zu berücksichtigen, wenn dies dem Wohl des Kindes besser entspricht.«

**Modell:** Das Modell folgt dem Wortlaut für die Wirksamkeit: Der Domizilelternteil entscheidet allein (`wohnortInsAusland`); die Pflicht zur Bemühung kommt als eigene Funktion daneben (`bemuehungspflicht`) und ändert nichts am Ergebnis von `wohnortInsAusland` (`bemuehung_aendert_wirksamkeit_nicht`). Ob eine Verletzung der Pflicht die Wirksamkeit berührt, sagt der Rechtssatz nicht.

## Befunde

* **§ 158 Abs 2: Ein minderjähriger Elternteil verwaltet das Vermögen des Kindes nicht und vertritt es nicht, ein volljähriger nur, wenn er entscheidungsfähig ist; Pflege und Erziehung bleiben (`minderjaehriger_elternteil`, `volljaehriger_braucht_entscheidungsfaehigkeit`).**
* **§ 160 Abs 3: Der Wille des Kindes ist zu berücksichtigen, soweit weder sein Wohl noch die Lebensverhältnisse der Eltern entgegenstehen; steht eines fest, ist es nein, auch wenn das andere offen ist (`wille_zu_beruecksichtigen_gdw`, `wille_entgegen_steht_fest`).**
* **§ 162: Der Aufenthalt darf bestimmt werden, soweit Pflege und Erziehung es erfordern und der Elternteil berechtigt ist; die Verlegung des Wohnorts ins Ausland: bei festgelegtem Haushalt entscheidet der Domizilelternteil, sonst nur Zustimmung beider oder Genehmigung des Gerichts (`aufenthalt_bestimmen_gdw`, `verlegung_ohne_zustimmung_unzulaessig`, `verlegung_festgelegter_haushalt`).**
* **§ 163: Weder das Kind noch die Eltern können in eine Maßnahme einwilligen, die die dauernde Fortpflanzungsunfähigkeit des minderjährigen Kindes zum Ziel hat; für andere Personen und für Maßnahmen ohne dieses Ziel trifft § 163 keine Aussage (`sterilisation_ausgeschlossen`, `sterilisation_andere_keine_aussage`, `sterilisation_nebenfolge_nicht_erfasst`).**

**Annahmen:** (1) Alter, Entscheidungsfähigkeit (als Wertung), die Haushaltsfestlegung, Zustimmung und Genehmigung sind Eingaben. (2) § 159 (Wohlverhaltensgebot) und § 161 (Folgepflicht des Kindes) sind Wertungsnormen (Kindeswohl, Alter, Entwicklung) und werden nur zitiert. (3) „Minderjährig“ heißt unter 18 Jahren (`Geschaeftsfaehigkeit.minderjaehrig`).

## Nicht modelliert

* § 159 (Wohlverhaltensgebot): Die Beeinträchtigung des Verhältnisses zu anderen Personen und ihre gerichtlichen und schadenersatzrechtlichen Folgen (RS0127236, RS0126872) sind Wertung und Einzelfall.
* § 160 Abs 1 und 2: Inhalt und Ausmaß der Pflege und Erziehung; Abs 3 Satz 2: die Abstufung des Gewichts des kindlichen Willens nach der Einsichtsfähigkeit (kein Zahlenmaß im Gesetz).
* § 161: das Befolgen der Anordnungen und die Rücksichtnahme der Eltern.
* § 162 Abs 1 Satz 2: Mitwirkung der Behörden bei der Ermittlung und Zurückholung; § 162 Abs 3 Satz 2: die Abwägung des Gerichts bei der Genehmigung (Wertung); RS0130737 (Reisedokumente, Auslandsreisen, Alltagsentscheidungen).
* § 158 Abs 2 Satz 2: „§ 181 ist sinngemäß anzuwenden“ (gerichtliche Maßnahmen bei fehlender Entscheidungsfähigkeit).
* § 163: Sterilisation durch gerichtliche Genehmigung oder für Volljährige (Erwachsenenschutz); das Gesetz sagt es hier nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 158 bis 163 ABGB, OGH RS0143791, RS0134332, RS0133521, RS0130737, RS0127236, RS0126872, RS0120370 | `minderjaehriger_elternteil`, `wille_zu_beruecksichtigen_gdw`, `aufenthalt_bestimmen_gdw`, `verlegung_ohne_zustimmung_unzulaessig`, `sterilisation_ausgeschlossen`

namespace AustrianLawLean.ABGB.ObsorgeInhalt

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.Geschaeftsfaehigkeit

/-! ## Inhalt der Obsorge (§ 158 ABGB) -/

/-- Die Aufgaben der Obsorge nach § 158 Abs 1. -/
inductive Aufgabe where
  /-- Pflege und Erziehung. -/
  | pflegeErziehung
  /-- Vermögensverwaltung. -/
  | vermoegensverwaltung
  /-- Vertretung. -/
  | vertretung
  deriving DecidableEq, Repr

/-- § 158 Abs 2: Ob ein obsorgebetrauter Elternteil mit dem Alter `alter` und der Entscheidungsfähigkeit `ef` (Wertung) das Recht und die
    Pflicht zur Aufgabe `a` hat. Pflege und Erziehung nimmt Abs 2 nicht aus; Vermögensverwaltung und Vertretung nur für den
    volljährigen, entscheidungsfähigen Elternteil. Ein minderjähriger Elternteil hat sie nicht, wie auch immer die Entscheidungsfähigkeit
    ausfällt. -/
def aufgabeZustaendig (alter : Nat) (ef : Wertung) : Aufgabe → Wertung
  | .pflegeErziehung => ja
  | .vermoegensverwaltung => if minderjaehrig alter then nein else ef
  | .vertretung => if minderjaehrig alter then nein else ef

/-- **Befund (§ 158 Abs 2 Satz 1):** Ein minderjähriger Elternteil verwaltet das Vermögen nicht und vertritt das Kind nicht, in jeder Lage
    der Entscheidungsfähigkeit; Pflege und Erziehung bleiben. -/
theorem minderjaehriger_elternteil (alter : Nat) (ef : Wertung) (h : alter < 18) :
    aufgabeZustaendig alter ef .vermoegensverwaltung = nein ∧ aufgabeZustaendig alter ef .vertretung = nein ∧
      aufgabeZustaendig alter ef .pflegeErziehung = ja := by
  simp [aufgabeZustaendig, minderjaehrig, h]

/-- **Befund (§ 158 Abs 2 Satz 2):** Ein volljähriger Elternteil hat Vermögensverwaltung und Vertretung genau so, wie er entscheidungsfähig
    ist: ja, nein oder offen. -/
theorem volljaehriger_braucht_entscheidungsfaehigkeit (alter : Nat) (ef : Wertung) (h : 18 ≤ alter) (a : Aufgabe)
    (ha : a ≠ .pflegeErziehung) : aufgabeZustaendig alter ef a = ef := by
  have h' : ¬ alter < 18 := by omega
  cases a <;> first | exact absurd rfl ha | simp [aufgabeZustaendig, minderjaehrig, h']

/-- **Beispiele (Grenze 18 Jahre, beidseitig):** Mit 17 Jahren nein, mit 18 Jahren so, wie der Elternteil entscheidungsfähig ist. -/
example : aufgabeZustaendig 17 ja .vertretung = nein ∧ aufgabeZustaendig 18 ja .vertretung = ja ∧
    aufgabeZustaendig 18 nein .vertretung = nein ∧ aufgabeZustaendig 18 offen .vermoegensverwaltung = offen := by
  decide

/-! ## Wille des Kindes (§ 160 Abs 3 ABGB) -/

/-- § 160 Abs 3 Satz 1: Auf den Willen des Kindes ist Bedacht zu nehmen, soweit nicht sein Wohl oder die Lebensverhältnisse der Eltern
    entgegenstehen. `wohlEntgegen` und `lebensverhaeltnisseEntgegen` sind Wertungen. -/
def willeZuBeruecksichtigen (wohlEntgegen lebensverhaeltnisseEntgegen : Wertung) : Wertung :=
  und (nicht wohlEntgegen) (nicht lebensverhaeltnisseEntgegen)

/-- **Befund (§ 160 Abs 3):** Der Wille des Kindes ist zu berücksichtigen (ja) genau dann, wenn weder das Wohl noch die Lebensverhältnisse
    entgegenstehen; steht eines von beiden fest, ist es nein. -/
theorem wille_zu_beruecksichtigen_gdw (w l : Wertung) :
    willeZuBeruecksichtigen w l = ja ↔ (w = nein ∧ l = nein) := by
  cases w <;> cases l <;> simp [willeZuBeruecksichtigen, und, nicht]

/-- **Befund (Feststehend schlägt offen):** Steht fest, dass das Wohl oder die Lebensverhältnisse entgegenstehen, ist das Ergebnis nein,
    auch wenn die andere Wertung offen ist. -/
theorem wille_entgegen_steht_fest (w l : Wertung) (h : w = ja ∨ l = ja) : willeZuBeruecksichtigen w l = nein := by
  cases w <;> cases l <;> simp_all [willeZuBeruecksichtigen, und, nicht]

/-- **Beispiele (alle Ausgänge):** ja, nein und offen kommen vor. -/
example : willeZuBeruecksichtigen nein nein = ja ∧ willeZuBeruecksichtigen ja offen = nein ∧
    willeZuBeruecksichtigen nein offen = offen := by
  decide

/-! ## Aufenthalt und Wohnort (§ 162 ABGB) -/

/-- § 162 Abs 1 Satz 1: Der berechtigte Elternteil darf den Aufenthalt bestimmen, soweit Pflege und Erziehung es erfordern. -/
def aufenthaltBestimmen (berechtigt erforderlich : Bool) : Bool := berechtigt && erforderlich

/-- Wer über die Verlegung des Wohnorts des Kindes ins Ausland entscheidet (§ 162 Abs 2 und 3). -/
inductive Verlegung where
  /-- Abs 2: Der Elternteil, der das Kind hauptsächlich betreut, entscheidet allein. -/
  | domizilelternteilAllein
  /-- Abs 3: mit Zustimmung beider Elternteile. -/
  | mitZustimmungBeider
  /-- Abs 3: mit Genehmigung des Gerichts. -/
  | mitGenehmigung
  /-- Abs 3: ohne beides unzulässig. -/
  | unzulaessig
  deriving DecidableEq, Repr

/-- § 162 Abs 2 und 3: Verlegung des Wohnorts des Kindes ins Ausland. Ist festgelegt, wer das Kind hauptsächlich betreut, hat dieser
    das alleinige Recht (Abs 2); sonst nur mit Zustimmung beider Elternteile oder Genehmigung des Gerichts (Abs 3). -/
def wohnortInsAusland (haushaltFestgelegt zustimmungBeider genehmigung : Bool) : Verlegung :=
  if haushaltFestgelegt then .domizilelternteilAllein
  else if zustimmungBeider then .mitZustimmungBeider
  else if genehmigung then .mitGenehmigung
  else .unzulaessig

/-- § 162 Abs 2 und 3 setzen obsorgeberechtigte Eltern voraus: Nur wenn beide mit der Obsorge betraut sind, rechnet das Modell
    den Weg der Verlegung ins Ausland (`wohnortInsAusland`). `none`: nicht beide betraut; dafür sagt Abs 3 nach dem Wortlaut nichts
    Eindeutiges. -/
def verlegungNachObsorge (beideBetraut haushaltFestgelegt zustimmungBeider genehmigung : Bool) : Option Verlegung :=
  if beideBetraut then some (wohnortInsAusland haushaltFestgelegt zustimmungBeider genehmigung) else none

/-- **Befund (§ 162):** Ohne gemeinsame Obsorge gibt es keinen gerechneten Weg; mit ihr den Weg von `wohnortInsAusland`. -/
theorem verlegung_nur_bei_gemeinsamer_obsorge (f z g : Bool) :
    verlegungNachObsorge false f z g = none ∧ verlegungNachObsorge true f z g = some (wohnortInsAusland f z g) := ⟨rfl, rfl⟩

/-- RS0143791: Der Domizilelternteil hat sich bei gemeinsamer Obsorge um die Zustimmung des anderen Elternteils zu bemühen; die
    Pflicht trifft ihn nur, wenn der Haushalt festgelegt und die Obsorge gemeinsam ist. -/
def bemuehungspflicht (haushaltFestgelegt gemeinsameObsorge : Bool) : Bool := haushaltFestgelegt && gemeinsameObsorge

/-- **Befund (§ 162 Abs 1):** Der Aufenthalt darf genau dann bestimmt werden, wenn der Elternteil berechtigt ist und Pflege und
    Erziehung es erfordern. -/
theorem aufenthalt_bestimmen_gdw (b e : Bool) : aufenthaltBestimmen b e = true ↔ (b = true ∧ e = true) := by
  cases b <;> cases e <;> simp [aufenthaltBestimmen]

/-- **Befund (§ 162 Abs 3):** Ist der Haushalt nicht festgelegt und fehlen Zustimmung beider Elternteile und Genehmigung des Gerichts, ist
    die Verlegung ins Ausland unzulässig. -/
theorem verlegung_ohne_zustimmung_unzulaessig : wohnortInsAusland false false false = .unzulaessig := by
  decide

/-- **Befund (§ 162 Abs 3, beide Wege):** Zustimmung beider oder Genehmigung des Gerichts genügt, jede für sich. -/
theorem verlegung_zwei_wege :
    wohnortInsAusland false true false = .mitZustimmungBeider ∧ wohnortInsAusland false false true = .mitGenehmigung := by
  decide

/-- **Befund (§ 162 Abs 2):** Ist der Haushalt festgelegt, entscheidet der Domizilelternteil allein, ob Zustimmung oder Genehmigung
    vorliegen oder nicht. -/
theorem verlegung_festgelegter_haushalt (z g : Bool) : wohnortInsAusland true z g = .domizilelternteilAllein := by
  simp [wohnortInsAusland]

/-- **Befund (Spannung zu RS0143791):** Die Pflicht zur Bemühung um die Zustimmung ändert das Ergebnis der Verlegung nicht: Das Ergebnis hängt
    nicht von ihr ab (Wirksamkeit nach dem Wortlaut). -/
theorem bemuehung_aendert_wirksamkeit_nicht (z g : Bool) :
    wohnortInsAusland true z g = .domizilelternteilAllein ∧ bemuehungspflicht true true = true ∧
      bemuehungspflicht true false = false ∧ bemuehungspflicht false true = false := by
  simp [wohnortInsAusland, bemuehungspflicht]

/-! ## Sterilisationsverbot (§ 163 ABGB) -/

/-- Wer in eine Maßnahme einwilligen soll. -/
inductive Einwilligender where
  /-- Das minderjährige Kind. -/
  | kind
  /-- Die Eltern. -/
  | eltern
  /-- Eine andere Person oder Stelle (etwa das Gericht): § 163 sagt dazu nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- § 163: `some false`: die Einwilligung ist ausgeschlossen (Maßnahme mit dem Ziel der dauernden Fortpflanzungsunfähigkeit des
    minderjährigen Kindes, Einwilligender Kind oder Eltern); `none`: § 163 trifft keine Aussage (anderer Einwilligender oder keine
    solche Maßnahme). Nicht geregelt heißt nicht erlaubt. -/
def einwilligungSterilisation (alter : Nat) (ziel : Bool) (w : Einwilligender) : Option Bool :=
  if minderjaehrig alter && ziel && w != .andere then some false else none

/-- **Befund (§ 163):** Weder das minderjährige Kind noch die Eltern können einwilligen. -/
theorem sterilisation_ausgeschlossen (alter : Nat) (h : alter < 18) (w : Einwilligender) (hw : w ≠ .andere) :
    einwilligungSterilisation alter true w = some false := by
  cases w <;> simp_all [einwilligungSterilisation, minderjaehrig]

/-- **Befund (§ 163):** Für eine andere Person oder Stelle trifft § 163 keine Aussage (`none`), nicht „erlaubt“. -/
theorem sterilisation_andere_keine_aussage (alter : Nat) (ziel : Bool) :
    einwilligungSterilisation alter ziel .andere = none := by
  simp [einwilligungSterilisation]

/-- **Befund (§ 163, „zum Ziel hat“):** Eine Behandlung, die die Fortpflanzungsunfähigkeit nur als Nebenfolge hat, ist nach dem Wortlaut
    nicht erfasst. -/
theorem sterilisation_nebenfolge_nicht_erfasst (alter : Nat) (w : Einwilligender) :
    einwilligungSterilisation alter false w = none := by
  simp [einwilligungSterilisation]

/-- **Beispiele (Grenze 18 Jahre, beidseitig):** Mit 17 Jahren ausgeschlossen, mit 18 Jahren sagt § 163 nichts. -/
example : einwilligungSterilisation 17 true .eltern = some false ∧ einwilligungSterilisation 17 true .kind = some false ∧
    einwilligungSterilisation 18 true .eltern = none := by
  decide

end AustrianLawLean.ABGB.ObsorgeInhalt
