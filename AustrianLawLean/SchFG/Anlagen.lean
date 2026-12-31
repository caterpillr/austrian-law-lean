import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Schifffahrtsanlagen: Baufristen, Benützung, Überprüfung, Erlöschen und Widerruf (§§ 47, 51, 52, 53, 55, 56 und 73 SchFG)

Fassung: RIS, Gesamtfassung des Schifffahrtsgesetzes (Gesetzesnummer `10012703`), Stand 29. Dezember 2026. § 47 (`NOR40104763`), § 56 (`NOR40104769`), § 51 (`NOR12158409`), § 52
(`NOR40155137`), § 53 (`NOR40104767`), § 55 (`NOR40170216`), § 73 (`NOR40104782`). CC BY 4.0, Quelle: Rechtsinformationssystem des Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 47 Abs 2:** „ist nicht erforderlich für Sportanlagen an oder auf anderen Gewässern als Wasserstraßen sowie für Anlagen gemäß § 56“
* **§ 56 Abs 4:** „Die Bestimmungen der §§ 48 bis 55 – mit Ausnahme des § 55 Abs. 4 – gelten nicht für die in Abs. 1 genannten
  Schifffahrtsanlagen.“
* **§ 51 Abs 3:** „ist im Bewilligungsbescheid für eine Sportanlage nur eine angemessene Frist für die Bauvollendung festzusetzen“
* **§ 51 Abs 4:** „Fristverlängerungen sind zulässig, wenn vor Ablauf der Frist unter Angabe berücksichtigungswürdiger Gründe darum
  angesucht wird“
* **§ 52 Abs 1:** „dürfen nach der Anzeige über die Bauvollendung erst benützt und betrieben werden, wenn die Behörde die erstmalige
  Überprüfung (Erstüberprüfung) vorgenommen und die Bewilligung zur Benützung erteilt hat.“
* **§ 53 Abs 3:** „wenn spätestens zwei Monate vor Ablauf der gemäß § 52 Abs. 2 festgesetzten Frist eine Bescheinigung“
* **§ 55 Abs 1 Z 6:** „wenn die Unterbrechung der Benützung mehr als drei Jahre gedauert hat“
* **§ 73 Abs 1:** „Nach früheren Rechtsvorschriften erteilte Bewilligungen gelten als solche im Sinne dieses Teiles.“
* **§ 55 Abs 2 Z 1:** „trotz zweier Mahnungen seitens der Behörde, zwischen denen ein Zeitraum von wenigstens vier Wochen zu liegen
  hat“

## Geltungsbeginn

Jede Funktion rechnet ab dem Tag, ab dem die zitierte Fassung gilt (`gueltigAb51`, `gueltigAb52`, `gueltigAb53`, `gueltigAb55`, `gueltigAb73`), und
gibt davor `none` bzw. `nichtGeregelt`; `ohneBewilligungsverfahren`, `fristUndAnzeige`, `mahnabstand28` und `zwangsrechtBesteht` haben
keinen Stichtag und geben die zitierte Fassung wieder. Weil erst §§ 47 und 56 sagen, für welche Anlagen das Verfahren gilt, rechnet auch die Fristverlängerung erst ab
deren zitierter Fassung (`gueltigAb47`, 26. März 2009).

## Rechtsprechung

Abgefragt am 29. Dezember 2026 (RIS-Rechtssätze je Norm, VwGH und Justiz, auch unter der Schreibweise ‚SchiffahrtsG‘ für §§ 52, 53
und 73): zu §§ 51 und 55 keine Treffer.

* VwGH 27. Jänner 2011, 2009/03/0105: § 72 Abs 2 Z 1 SchFG erfasst jede Errichtung ohne Bewilligung, soweit keine nachträglich nach
  § 53 Abs 1 erteilt wird. Die Strafen rechnet dieses Modul nicht.
* VwGH 6. September 2005, 2002/03/0144: zur Strafbarkeit der Benützung einer nach § 53 Abs 2 gesperrten Anlage.
* VwGH 18. Juni 1997, 95/03/0060 (zum SchiffahrtsG 1990, § 52 Abs 5): Eine Schleuse, die Schifffahrtspolizeiorgane unter Wahrnehmung
  ihrer Aufgaben mitbedienen, ist von ihnen ‚betreut‘. Für § 53 Abs 5 SchFG ist das nur eine **Analogie** zur alten Fassung; das
  Modell nimmt die Betreuung als Eingabe.

## Befunde

* **Nicht jede Schifffahrtsanlage kennt diese Regeln:** Für Anlagen, die von der Bundes- oder einer Landesverwaltung verwaltet oder
  betrieben werden, gelten die §§ 48 bis 55 außer § 55 Abs 4 nicht (§ 56 Abs 4); eine Sportanlage abseits der Wasserstraßen braucht
  keine Bewilligung (§ 47 Abs 2).
* **Bei Sportanlagen setzt die Behörde nur eine Frist für die Fertigstellung (§ 51 Abs 3):** Ein versäumter Baubeginn lässt die
  Bewilligung dort nicht erlöschen, bei anderen Anlagen schon (`sportanlage_kein_baubeginn`).
* **Zerstörung allein beendet die Bewilligung nicht:** Erst wenn die Benützung deshalb mehr als drei Jahre unterbrochen war, erlischt
  sie (§ 55 Abs 1 Z 6).
* **Drei Jahre Nichtbenützung sind kein Erlöschen, sondern ein Widerrufsgrund (§ 55 Abs 2 Z 4).**

**Annahmen und Lesarten:** (0) Die Anlage liegt im Geltungsbereich des 3. Teiles (§ 45: Gewässer, Bundesheereinsatz). (1) Die Fristen für Baubeginn und Bauvollendung sind im Bescheid kalendermäßig festgesetzte Tage. Ob sich
ein solcher Tag, der auf einen Samstag, Sonntag oder Feiertag fällt, nach § 33 Abs 2 AVG verschiebt, wählt der Aufrufer mit `regel`
(`.keine` oder `.avg33`). (2) „Mehr als drei Jahre“ wird mit § 902 Abs 2 ABGB gerechnet: am Jahrestag sind es genau drei Jahre.
(3) „Ein Zeitraum von wenigstens vier Wochen“ zwischen den Mahnungen: Mit 29 Tagen Abstand oder mehr liegen 28 volle Tage
dazwischen (`ja`), mit weniger als 28 nicht (`nein`); genau 28 Tage Abstand sind `offen`, weil auch die Lesart ‚28 volle Tage
dazwischen‘ möglich ist. (4) Bei § 53 Abs 3 werden die zwei
Monate zurückgerechnet; liegt das Fristende am letzten Tag eines Monats, ist zwischen dem gleichen Monatstag und dem letzten Tag
des Zielmonats `offen`. (5) Ob § 55 Abs 2 Z 5 und 6 auch Bewilligungen erfasst, die vor dem 21. Mai 2015 erteilt wurden, sagt der
Text nicht; das Modell wendet die geltende Fassung an (Lesart; § 158 Abs 12 sieht keinen Übergang vor).

**Frühjahr 2020** (COVID-19-Verwaltungsrechtliches Begleitgesetz): Das Ansuchen um Fristverlängerung wird als Antrag behandelt
(Lesart): Berührt die Zeit von der Festsetzung bis zum Fristende den 22. März bis 30. April 2020, ist ein sonst verspätetes
Ansuchen bis zum verlängerten Ende `offen`. Die Fristen für Baubeginn und Bauvollendung selbst sind Leistungsfristen, keine
Anträge oder Entscheidungsfristen; das Modell verschiebt sie nicht.

**Weitere Lesarten:** (6) § 55 Abs 1 Z 6 verlangt auch bei gänzlicher Zerstörung, dass die Unterbrechung mehr als drei Jahre
dauert. Eine schon beendete Unterbrechung oder Nichtbenützung (Z 4) ist nicht eingebbar. (7) Die Bescheinigung nach § 53 Abs 3
kommt von einem dort genannten Aussteller und bestätigt, dass die Anlage den Anforderungen entspricht; beides wird vorausgesetzt.
(8) Eine Sportanlage ist nach § 2 Z 25 keine, wenn sie auch gewerblichen Zwecken dient.
(9) Bei einer Sportanlage übergeht `erloschen` eine Baubeginnfrist, die ein Bescheid trotz § 51 Abs 3 dennoch setzt (§ 55 Abs 1 Z 5
stellt auf die ‚bestimmte‘ Frist ab; die Gegenlesart ließe auch diese Frist gelten).

## Nicht modelliert

* Die Festsetzung der Fristen (§ 51 Abs 1, „angemessen“), Teilfristen und ihre Versäumung, die Anhörung der Parteien (Abs 4).
* Die Verordnung über die Intervalle der Nachüberprüfung (§ 52 Abs 2) und die Überprüfung von Amts wegen (Abs 3).
* Die Mängelbehebung (§ 53 Abs 1 und 2) und die Übertragung der Überprüfung (Abs 4).
* @nicht-modelliert 10012703/p73/abs2: Maßnahmen der Behörde für weitergeltende Anlagen (Ermessen).
* @nicht-modelliert 10012703/p73/abs3: Alte Anlagen ohne Bewilligungspflicht: öffentliche Anlage, §§ 52 bis 54 mit dem Eigentümer
  an Stelle des Bewilligungsinhabers; `Anlagen`-Funktionen setzen einen Bewilligungsinhaber voraus.
* Die übrigen Bestimmungen über Schifffahrtsanlagen (§§ 45, 46, 48 bis 50, 54, 57 bis 72); nach § 66 Abs 3 gelten §§ 51 bis 53 und 55 für sonstige Anlagen an
  Wasserstraßen sinngemäß, das rechnet das Modell nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 47 Abs 2, 51, 52 Abs 1, 53 Abs 3 und 5, 55, 56 Abs 1, 2 und 4, 73 Abs 1 SchFG | `sportanlage_kein_baubeginn`, `mahnabstand28`

namespace AustrianLawLean.SchFG.Anlagen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (beruehrt2020 offenBis verlaengertAntrag)
open AustrianLawLean.Grundlagen.Fristende (Regel Ende Fristkalender)

/-- Ab hier gilt die zitierte Fassung des § 51. -/
def gueltigAb51 : Datum := ⟨1997, 7, 1⟩

/-- Ab hier gilt die zitierte Fassung des § 52. -/
def gueltigAb52 : Datum := ⟨2015, 1, 1⟩

/-- Ab hier gilt die zitierte Fassung des § 53. -/
def gueltigAb53 : Datum := ⟨2009, 3, 26⟩

/-- Ab hier gilt die zitierte Fassung des § 55. -/
def gueltigAb55 : Datum := ⟨2015, 5, 21⟩

/-! ## Wofür das Verfahren nicht gilt (§ 47 Abs 2 und § 56) -/

/-- Ab hier gilt die zitierte Fassung der §§ 47 und 56. -/
def gueltigAb47 : Datum := ⟨2009, 3, 26⟩

/-- § 47 Abs 2 und § 56 Abs 4 SchFG: Ist die Anlage vom Bewilligungsverfahren ausgenommen? Das sind Anlagen, die von der Bundes-
oder einer Landesverwaltung verwaltet oder betrieben werden (§ 56 Abs 1), und Sportanlagen an oder auf anderen Gewässern als
Wasserstraßen. `sportanlage` meint den Begriff des § 2 Z 25: Eine auch gewerblich genutzte Anlage ist keine. Für diese Sportanlagen gelten nur § 52 Abs 3, § 53 Abs 2 und die Bauvorschriften, für die Verwaltungsanlagen von den
§§ 48 bis 55 nur § 55 Abs 4.
@key 10012703/p47/abs2
@key 10012703/p56/abs4 -/
def ohneBewilligungsverfahren (verwaltungsanlage sportanlage wasserstrasse : Bool) : Bool :=
  verwaltungsanlage || (sportanlage && !wasserstrasse)

/-- § 47 Abs 2: Die Sportanlage an der Wasserstraße braucht die Bewilligung, abseits davon nicht; die Verwaltungsanlage nie. -/
theorem ausnahme_vom_verfahren :
    ohneBewilligungsverfahren false true true = false ∧ ohneBewilligungsverfahren false true false = true ∧
    ohneBewilligungsverfahren false false false = false ∧ ohneBewilligungsverfahren true false true = true := by decide

/-- § 56 Abs 1 und 2 SchFG: Gilt die Anlage der Bundes- oder Landesverwaltung als bewilligt? Mit der Anzeige, sofern Rechte Dritter
nicht berührt werden und die Erfordernisse der Schifffahrt und öffentliche Interessen berücksichtigt sind; mit der Anzeige der
Auflassung gilt die Bewilligung als erloschen. `none` vor der zitierten Fassung.
@key 10012703/p56/abs1
@key 10012703/p56/abs2 -/
def anzeigeBewilligt (stichtag : Datum) (angezeigt auflassungAngezeigt : Bool)
    (rechteDritterBeruehrt schifffahrtBeruecksichtigt interessenBeruecksichtigt : Wertung) : Option Wertung :=
  if Datum.lt stichtag gueltigAb47 then none
  else some (Wertung.und (Wertung.ofBool (angezeigt && !auflassungAngezeigt))
    (Wertung.und (Wertung.nicht rechteDritterBeruehrt)
      (Wertung.und schifffahrtBeruecksichtigt interessenBeruecksichtigt)))

/-- § 56 Abs 2: Ohne Anzeige und nach der Anzeige der Auflassung gilt nichts als nach Abs 2 bewilligt; berührte Rechte Dritter
schaden. Die Wasserübungsplätze des Abs 3, die keine Anzeige brauchen, rechnet das Modell nicht. -/
theorem anzeige_statt_bescheid :
    anzeigeBewilligt ⟨2026, 7, 1⟩ true false .nein .ja .ja = some .ja ∧
    anzeigeBewilligt ⟨2026, 7, 1⟩ false false .nein .ja .ja = some .nein ∧
    anzeigeBewilligt ⟨2026, 7, 1⟩ true true .nein .ja .ja = some .nein ∧
    anzeigeBewilligt ⟨2026, 7, 1⟩ true false .ja .ja .ja = some .nein ∧
    anzeigeBewilligt ⟨2026, 7, 1⟩ true false .offen .ja .ja = some .offen ∧
    anzeigeBewilligt ⟨2026, 7, 1⟩ true false .nein .ja .nein = some .nein ∧
    anzeigeBewilligt ⟨2009, 3, 25⟩ true false .nein .ja .ja = none := by decide

/-!
@nicht-modelliert 10012703/p47/abs1: Was bewilligungspflichtig ist (Neuerrichtung, Wiederverwendung, wesentliche Änderung) ist Voraussetzung der Funktionen dieses Moduls.
@nicht-modelliert 10012703/p47/abs3: Instandhaltung und Instandsetzung sind keine wesentliche Änderung (Abgrenzung im Einzelfall).
@nicht-modelliert 10012703/p47/abs4: Entfernung von Anlagen ohne Bewilligung auf Kosten des Verfügungsberechtigten.
@nicht-modelliert 10012703/p56/abs3: Übungsbetrieb des Bundesheeres an militärischen Wasserübungsplätzen ohne Anzeige.
-/

/-! ## Fristen für Baubeginn und Bauvollendung (§ 51) -/

/-- Welche Anzeigen und Fristen § 51 kennt. -/
inductive Bauschritt where
  | baubeginn
  | bauvollendung
  deriving DecidableEq, Repr

/-- § 51 Abs 2 und 3 SchFG: Muss der Bewilligungsinhaber den Schritt anzeigen (und setzt die Behörde dafür eine Frist)? Bei einer
Sportanlage nur für die Bauvollendung, für ausgenommene Anlagen (`ohneBewilligungsverfahren`) gar nicht.
@key 10012703/p51/abs1
@key 10012703/p51/abs2
@key 10012703/p51/abs3 -/
def fristUndAnzeige (verwaltungsanlage sportanlage wasserstrasse : Bool) : Bauschritt → Bool
  | .baubeginn => !ohneBewilligungsverfahren verwaltungsanlage sportanlage wasserstrasse && !sportanlage
  | .bauvollendung => !ohneBewilligungsverfahren verwaltungsanlage sportanlage wasserstrasse

/-- § 51 Abs 3: Bei Sportanlagen gibt es nur die Frist für die Bauvollendung. (Ausgewiesen: folgt unmittelbar aus der
Definition.) -/
theorem sportanlage_nur_vollendung :
    fristUndAnzeige false true true .baubeginn = false ∧ fristUndAnzeige false true true .bauvollendung = true ∧
    fristUndAnzeige false false true .baubeginn = true ∧ fristUndAnzeige false false true .bauvollendung = true ∧
    fristUndAnzeige false true false .bauvollendung = false ∧ fristUndAnzeige true false true .bauvollendung = false := by decide

/-- Ergebnis eines Ansuchens um Fristverlängerung. -/
inductive Verlaengerung where
  /-- Die Verlängerung ist zulässig (die Behörde darf verlängern, § 51 Abs 4 gibt keinen Anspruch). -/
  | zulaessig
  | unzulaessig
  | offen
  /-- Vor der zitierten Fassung. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 51 Abs 4 SchFG: Ist eine Verlängerung der Frist zulässig? Das Ansuchen muss vor Ablauf der Frist eingebracht sein und
berücksichtigungswürdige Gründe angeben. `festgesetzt` ist der Tag, an dem die Frist festgesetzt wurde (nur für das Frühjahr
2020 von Belang), `ausgenommen` das Ergebnis von `ohneBewilligungsverfahren`, `fristTag` ihr Ende (verschoben nach der Regel des Aufrufers). Ein verspätetes
Ansuchen ist unzulässig, gleich wie die Gründe liegen.
@key 10012703/p51/abs4 -/
def verlaengerung (festgesetzt fristTag ansuchen : Datum) (regel : Regel) (kalender : Fristkalender) (ausgenommen : Bool)
    (gruende : Wertung) : Verlaengerung :=
  if Datum.lt ansuchen gueltigAb47 || ausgenommen then .nichtGeregelt
  else
    let rechtzeitig := offenBis ((regel.ende kalender fristTag.toTag).rechtzeitig ansuchen.toTag)
      (beruehrt2020 festgesetzt fristTag) (regel.ende kalender (verlaengertAntrag festgesetzt fristTag).toTag) ansuchen
    match Wertung.und rechtzeitig gruende with
    | .ja => .zulaessig
    | .nein => .unzulaessig
    | .offen => .offen

/-- § 51 Abs 4: Das Ansuchen am letzten Tag ist noch rechtzeitig, am Tag danach nicht; ohne Gründe ist die Verlängerung nicht
zulässig, bei offenen Gründen bleibt es offen. -/
theorem schfg_verlaengerung_grenzen :
    verlaengerung ⟨2025, 9, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 9, 30⟩ .keine {} false .ja = .zulaessig ∧
    verlaengerung ⟨2025, 9, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 10, 1⟩ .keine {} false .ja = .unzulaessig ∧
    verlaengerung ⟨2025, 9, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 9, 30⟩ .keine {} false .nein = .unzulaessig ∧
    verlaengerung ⟨2025, 9, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 9, 30⟩ .keine {} false .offen = .offen ∧
    verlaengerung ⟨2025, 9, 1⟩ ⟨2026, 10, 3⟩ ⟨2026, 10, 5⟩ .avg33 {} false .ja = .zulaessig ∧
    verlaengerung ⟨2025, 9, 1⟩ ⟨2026, 10, 3⟩ ⟨2026, 10, 5⟩ .keine {} false .ja = .unzulaessig ∧
    verlaengerung ⟨2019, 9, 2⟩ ⟨2020, 4, 1⟩ ⟨2020, 5, 11⟩ .keine {} false .ja = .offen ∧
    verlaengerung ⟨2019, 9, 2⟩ ⟨2020, 4, 1⟩ ⟨2020, 5, 12⟩ .keine {} false .ja = .unzulaessig ∧
    verlaengerung ⟨2025, 9, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 9, 30⟩ .keine {} true .ja = .nichtGeregelt := by decide +kernel

/-! ## Benützung (§ 52 Abs 1) und Absehen von der Überprüfung (§ 53 Abs 3 und 5) -/

/-- Die Tatsachen zu einer neu errichteten oder wesentlich geänderten Schifffahrtsanlage. -/
structure Anlage where
  /-- Neu errichtet oder wesentlich geändert. -/
  neuOderWesentlichGeaendert : Bool
  /-- Dient der gewerbsmäßigen Schifffahrt oder anderen gewerblichen Zwecken. -/
  gewerblich : Bool
  bauvollendungAngezeigt : Bool
  erstueberpruefungErfolgt : Bool
  benuetzungsbewilligung : Bool
  /-- Die Anlage wird durch Organe der Schifffahrtsaufsicht betreut (§ 53 Abs 5). -/
  vonAufsichtBetreut : Bool
  /-- Von der Bundes- oder einer Landesverwaltung verwaltet oder betrieben (§ 56 Abs 1). -/
  verwaltungsanlage : Bool
  sportanlage : Bool
  /-- Liegt an oder auf einer Wasserstraße (§ 15). -/
  aufWasserstrasse : Bool
  deriving DecidableEq, Repr

/-- § 52 Abs 1 SchFG: Steht § 52 Abs 1 der Benützung entgegen? `some true`: ja, die Anlage darf noch nicht benützt werden. Eine
Anlage, die § 52 Abs 1 nicht erfasst, ist damit nicht schon benützbar (andere Bestimmungen bleiben unberührt). `none` vor der
zitierten Fassung.
@key 10012703/p52/abs1 -/
def benuetzungGesperrt (stichtag : Datum) (a : Anlage) : Option Bool :=
  if Datum.lt stichtag gueltigAb52 then none
  else some (!ohneBewilligungsverfahren a.verwaltungsanlage (a.sportanlage && !a.gewerblich) a.aufWasserstrasse &&
    a.neuOderWesentlichGeaendert && a.gewerblich &&
    !(a.bauvollendungAngezeigt && a.erstueberpruefungErfolgt && a.benuetzungsbewilligung))

/-- Eine gewerbliche Anlage, fertig angezeigt und überprüft, aber ohne Benützungsbewilligung. -/
def musterAnlage : Anlage :=
  { neuOderWesentlichGeaendert := true, gewerblich := true, bauvollendungAngezeigt := true, erstueberpruefungErfolgt := true,
    benuetzungsbewilligung := false, vonAufsichtBetreut := false, verwaltungsanlage := false, sportanlage := false,
    aufWasserstrasse := true }

/-- § 52 Abs 1: Ohne Bewilligung zur Benützung ist die neue gewerbliche Anlage gesperrt, mit Anzeige, Überprüfung und Bewilligung
nicht; jedes der drei Erfordernisse zählt; eine Anlage, die weder der gewerbsmäßigen Schifffahrt noch anderen gewerblichen Zwecken dient, ist nicht erfasst. -/
theorem schfg_benuetzung_grenzen :
    benuetzungGesperrt ⟨2026, 7, 1⟩ musterAnlage = some true ∧
    benuetzungGesperrt ⟨2026, 7, 1⟩ { musterAnlage with benuetzungsbewilligung := true } = some false ∧
    benuetzungGesperrt ⟨2026, 7, 1⟩
      { musterAnlage with benuetzungsbewilligung := true, erstueberpruefungErfolgt := false } = some true ∧
    benuetzungGesperrt ⟨2026, 7, 1⟩
      { musterAnlage with benuetzungsbewilligung := true, bauvollendungAngezeigt := false } = some true ∧
    benuetzungGesperrt ⟨2026, 7, 1⟩ { musterAnlage with gewerblich := false } = some false ∧
    benuetzungGesperrt ⟨2026, 7, 1⟩ { musterAnlage with neuOderWesentlichGeaendert := false } = some false ∧
    benuetzungGesperrt ⟨2026, 7, 1⟩ { musterAnlage with verwaltungsanlage := true } = some false ∧
    benuetzungGesperrt ⟨2026, 7, 1⟩ { musterAnlage with sportanlage := true, aufWasserstrasse := false } = some true := by decide

/-- § 53 Abs 3 und 5 SchFG: Darf die Behörde wegen einer Bescheinigung von der wiederkehrenden Überprüfung absehen? Die
Bescheinigung (Ingenieurkonsulent oder betraute Körperschaft) muss spätestens zwei Monate vor Ablauf der Überprüfungsfrist
vorliegen. Bei Anlagen, die Organe der Schifffahrtsaufsicht betreuen, gelten die Abs 1 bis 4 nicht (`nichtGeregelt`).
Die zwei Monate werden zurückgerechnet (`monateZurueck`); liegt das Fristende am Monatsende, ist die Spanne zwischen gleichem
Monatstag und letztem Tag des Zielmonats offen. Ist das zurückgerechnete Ende ein Samstag, Sonntag oder Feiertag, ist eine
Bescheinigung bis zum folgenden Werktag ebenfalls offen (ob die Frist rückt, sagt der Text nicht).
@key 10012703/p53/abs3
@key 10012703/p53/abs5 -/
def absehenZulaessig (fristEnde bescheinigung : Datum) (a : Anlage) : Verlaengerung :=
  if Datum.lt bescheinigung gueltigAb53 || a.vonAufsichtBetreut ||
      ohneBewilligungsverfahren a.verwaltungsanlage (a.sportanlage && !a.gewerblich) a.aufWasserstrasse then .nichtGeregelt
  else
    let gleich := monateZurueck fristEnde 2
    let monatsende : Datum :=
      if fristEnde.tag = Datum.tageImMonat fristEnde.jahr fristEnde.monat then
        ⟨gleich.jahr, gleich.monat, Datum.tageImMonat gleich.jahr gleich.monat⟩
      else gleich
    if Datum.le bescheinigung gleich then .zulaessig
    else if Datum.le bescheinigung monatsende then .offen
    else if (Regel.avg33.ende {} monatsende.toTag).rechtzeitig bescheinigung.toTag != .nein then .offen
    else .unzulaessig

/-- § 53 Abs 3: Bei Fristende 30. September ist der 30. Juli noch rechtzeitig, der 31. Juli liegt in der offenen Spanne (Monatsende),
der 1. August ist zu spät; bei Fristende 15. Oktober ist Montag, der 17. August, noch offen (der 15. August ist ein Samstag), der
18. nicht mehr zulässig; bei Fristende 15. März ist der 15. Jänner rechtzeitig, der 16. nicht; bei betreuten Anlagen gilt die Regel
nicht. -/
theorem schfg_absehen_grenzen :
    absehenZulaessig ⟨2026, 9, 30⟩ ⟨2026, 7, 30⟩ musterAnlage = .zulaessig ∧
    absehenZulaessig ⟨2026, 9, 30⟩ ⟨2026, 7, 31⟩ musterAnlage = .offen ∧
    absehenZulaessig ⟨2026, 9, 30⟩ ⟨2026, 8, 1⟩ musterAnlage = .unzulaessig ∧
    absehenZulaessig ⟨2026, 10, 15⟩ ⟨2026, 8, 17⟩ musterAnlage = .offen ∧
    absehenZulaessig ⟨2026, 10, 15⟩ ⟨2026, 8, 18⟩ musterAnlage = .unzulaessig ∧
    absehenZulaessig ⟨2026, 3, 15⟩ ⟨2026, 1, 15⟩ musterAnlage = .zulaessig ∧
    absehenZulaessig ⟨2026, 3, 15⟩ ⟨2026, 1, 16⟩ musterAnlage = .unzulaessig ∧
    absehenZulaessig ⟨2026, 9, 30⟩ ⟨2026, 7, 1⟩ { musterAnlage with vonAufsichtBetreut := true } = .nichtGeregelt ∧
    absehenZulaessig ⟨2026, 9, 30⟩ ⟨2026, 7, 1⟩ { musterAnlage with verwaltungsanlage := true } = .nichtGeregelt := by decide

/-!
@nicht-modelliert 10012703/p52/abs2: Verordnungsermächtigung zu den Intervallen der Nachüberprüfung.
@nicht-modelliert 10012703/p52/abs3: Überprüfung von Amts wegen bei Verdacht, Befugnis der Behörde.
@nicht-modelliert 10012703/p53/abs1: Vorschreibung der Mängelbehebung bei der Erstüberprüfung und nachträgliche Bewilligung geringfügiger Abweichungen (Ermessen).
@nicht-modelliert 10012703/p53/abs2: Vorschreibungen bei sonstigen Überprüfungen (Ermessen).
@nicht-modelliert 10012703/p53/abs4: Übertragung der Überprüfung an Körperschaften durch Verordnung.
-/

/-! ## Erlöschen (§ 55 Abs 1) -/

/-- Die Tatsachen, die § 55 Abs 1 nennt. Die Tage sind optional: `none` heißt ‚nicht eingetreten‘. -/
structure Stand where
  /-- Tag, mit dessen Ablauf eine befristete Bewilligung endet (§ 50); `none`: unbefristet. -/
  befristetBis : Option Datum
  verzicht : Bool
  /-- Tod des Verfügungsberechtigten und rechtskräftige Beendigung des Verlassenschaftsverfahrens (Z 3). -/
  verlassenschaftRechtskraeftigBeendet : Bool
  rechtspersoenlichkeitErloschen : Bool
  sportanlage : Bool
  /-- Von der Bundes- oder einer Landesverwaltung verwaltet oder betrieben (§ 56 Abs 1). -/
  verwaltungsanlage : Bool
  aufWasserstrasse : Bool
  /-- Festgesetzte oder verlängerte Frist für den Baubeginn (§ 51 Abs 1 und 4); bei Sportanlagen gibt es keine. -/
  fristBaubeginn : Datum
  /-- Festgesetzte oder verlängerte Frist für die Bauvollendung. -/
  fristBauvollendung : Datum
  /-- Ein rechtzeitiges Ansuchen um Verlängerung der Baubeginnfrist ist noch unerledigt (§ 51 Abs 4). -/
  ansuchenBaubeginnOffen : Bool
  /-- Ebenso für die Bauvollendungsfrist. -/
  ansuchenVollendungOffen : Bool
  /-- Tag, an dem die Errichtung in Angriff genommen wurde. -/
  begonnen : Option Datum
  /-- Tag der Fertigstellung. -/
  fertig : Option Datum
  /-- Erster Tag der Unterbrechung der Benützung durch Zerstörung, die die ordnungsgemäße Benützung unmöglich macht; `none`: nicht
  zerstört. -/
  unterbrochenDurchZerstoerungSeit : Option Datum
  wasserrechtlicheBewilligungErloschen : Bool
  enteignet : Bool
  deriving DecidableEq, Repr

/-- § 55 Abs 1 Z 5: Ist bis zum Stichtag eine Frist versäumt? Versäumt ist sie, wenn der Schritt nicht bis zum Fristende gesetzt
wurde und der Stichtag nach dem Fristende liegt. -/
def versaeumt (frist stichtag : Datum) (gesetzt : Option Datum) (regel : Regel) (k : Fristkalender) : Wertung :=
  let e := regel.ende k frist.toTag
  let nachFrist : Wertung :=
    Wertung.nicht (e.rechtzeitig stichtag.toTag)
  let nichtRechtzeitigGesetzt : Wertung :=
    match gesetzt with
    | none => .ja
    | some t => Wertung.nicht (e.rechtzeitig t.toTag)
  Wertung.und nachFrist nichtRechtzeitigGesetzt

/-- Solange ein rechtzeitiges Verlängerungsansuchen unerledigt ist, ist offen, ob die versäumte Frist zum Erlöschen führt. -/
def trotzAnsuchen (ansuchenOffen : Bool) (v : Wertung) : Wertung := if ansuchenOffen && v == .ja then .offen else v

/-- § 55 Abs 1 SchFG: Ist die Bewilligung am Stichtag erloschen? Jeder der acht Gründe genügt. `none` vor der zitierten Fassung und
für Anlagen, für die § 55 Abs 1 nicht gilt (`ohneBewilligungsverfahren`).
@key 10012703/p55/abs1 -/
def erloschen (stichtag : Datum) (s : Stand) (regel : Regel) (k : Fristkalender) : Option Wertung :=
  if Datum.lt stichtag gueltigAb55 || ohneBewilligungsverfahren s.verwaltungsanlage s.sportanlage s.aufWasserstrasse then none
  else
    let z1 := match s.befristetBis with | some t => Datum.lt t stichtag | none => false
    let z6 := match s.unterbrochenDurchZerstoerungSeit with
      | some t => Datum.lt (t.plusJahre 3) stichtag
      | none => false
    let sonst := z1 || s.verzicht || s.verlassenschaftRechtskraeftigBeendet || s.rechtspersoenlichkeitErloschen || z6 ||
      s.wasserrechtlicheBewilligungErloschen || s.enteignet
    let beginn : Wertung :=
      if s.sportanlage then .nein
      else trotzAnsuchen s.ansuchenBaubeginnOffen (versaeumt s.fristBaubeginn stichtag s.begonnen regel k)
    let z5 := Wertung.oder beginn
      (trotzAnsuchen s.ansuchenVollendungOffen (versaeumt s.fristBauvollendung stichtag s.fertig regel k))
    some (Wertung.oder (Wertung.ofBool sonst) z5)

/-- Eine fertiggestellte, unbefristete Anlage ohne Erlöschensgrund. -/
def musterStand : Stand :=
  { befristetBis := none, verzicht := false, verlassenschaftRechtskraeftigBeendet := false,
    rechtspersoenlichkeitErloschen := false, sportanlage := false, verwaltungsanlage := false, aufWasserstrasse := true, fristBaubeginn := ⟨2025, 3, 31⟩,
    fristBauvollendung := ⟨2026, 3, 31⟩, ansuchenBaubeginnOffen := false, ansuchenVollendungOffen := false, begonnen := some ⟨2025, 3, 1⟩, fertig := some ⟨2026, 3, 31⟩,
    unterbrochenDurchZerstoerungSeit := none, wasserrechtlicheBewilligungErloschen := false, enteignet := false }

/-- § 55 Abs 1 Z 1 und Z 6: Die befristete Bewilligung besteht am letzten Tag noch und erlischt mit dessen Ablauf; die
Unterbrechung durch Zerstörung muss mehr als drei Jahre dauern. -/
theorem befristung_und_zerstoerung_grenzen :
    erloschen ⟨2026, 7, 1⟩ musterStand .keine {} = some .nein ∧
    erloschen ⟨2026, 6, 30⟩ { musterStand with befristetBis := some ⟨2026, 6, 30⟩ } .keine {} = some .nein ∧
    erloschen ⟨2026, 7, 1⟩ { musterStand with befristetBis := some ⟨2026, 6, 30⟩ } .keine {} = some .ja ∧
    erloschen ⟨2026, 7, 1⟩ { musterStand with unterbrochenDurchZerstoerungSeit := some ⟨2023, 7, 1⟩ } .keine {} = some .nein ∧
    erloschen ⟨2026, 7, 2⟩ { musterStand with unterbrochenDurchZerstoerungSeit := some ⟨2023, 7, 1⟩ } .keine {} = some .ja ∧
    erloschen ⟨2026, 7, 1⟩ { musterStand with enteignet := true } .keine {} = some .ja ∧
    erloschen ⟨2026, 7, 1⟩ { musterStand with enteignet := true, verwaltungsanlage := true } .keine {} = none := by decide

/-- § 55 Abs 1 Z 5: Wurde die Anlage nicht bis zum Fristende fertiggestellt, ist die Bewilligung am Tag danach erloschen, am letzten
Tag noch nicht; eine verspätete Fertigstellung heilt das nicht. -/
theorem baufrist_grenzen :
    erloschen ⟨2026, 3, 31⟩ { musterStand with fertig := none } .keine {} = some .nein ∧
    erloschen ⟨2026, 4, 1⟩ { musterStand with fertig := none } .keine {} = some .ja ∧
    erloschen ⟨2026, 7, 1⟩ { musterStand with fertig := some ⟨2026, 4, 1⟩ } .keine {} = some .ja ∧
    erloschen ⟨2026, 7, 1⟩ { musterStand with begonnen := some ⟨2025, 4, 1⟩ } .keine {} = some .ja ∧
    erloschen ⟨2026, 4, 1⟩ { musterStand with fertig := none, ansuchenVollendungOffen := true } .keine {} = some .offen ∧
    erloschen ⟨2026, 7, 1⟩ { musterStand with begonnen := none, ansuchenBaubeginnOffen := true } .keine {} = some .offen := by
  decide

/-- § 51 Abs 3 mit § 55 Abs 1 Z 5: Bei der Sportanlage schadet ein später Baubeginn nicht, bei anderen Anlagen schon. -/
theorem sportanlage_kein_baubeginn :
    erloschen ⟨2026, 7, 1⟩ { musterStand with begonnen := none, sportanlage := true } .keine {} = some .nein ∧
    erloschen ⟨2026, 7, 1⟩ { musterStand with begonnen := none } .keine {} = some .ja := by decide

/-! ## Bewilligungen nach früheren Rechtsvorschriften (§ 73 Abs 1) -/

/-- Ab hier gilt die zitierte Fassung des § 73. -/
def gueltigAb73 : Datum := ⟨2009, 3, 26⟩

/-- § 73 Abs 1 SchFG: Ist eine nach früheren Rechtsvorschriften erteilte Bewilligung nach den Übergangsregeln erloschen? Sonst
gilt sie als Bewilligung im Sinne des 3. Teils weiter. `dreiJahreUnbenuetztVorTeil`: Die Anlage war vor dem Inkrafttreten des
3. Teils mehr als drei Jahre nicht benützt (aus welchen Gründen immer). `none` vor der zitierten Fassung.
@key 10012703/p73/abs1 -/
def altbewilligungErloschen (stichtag : Datum) (dreiJahreUnbenuetztVorTeil wasserrechtlichErloschen : Bool) : Option Bool :=
  if Datum.lt stichtag gueltigAb73 then none
  else some (dreiJahreUnbenuetztVorTeil || wasserrechtlichErloschen)

/-- § 73 Abs 1: Jeder der beiden Gründe genügt; ohne sie gilt die alte Bewilligung weiter. -/
theorem altbewilligung :
    altbewilligungErloschen ⟨2026, 7, 1⟩ true false = some true ∧ altbewilligungErloschen ⟨2026, 7, 1⟩ false true = some true ∧
    altbewilligungErloschen ⟨2026, 7, 1⟩ false false = some false ∧ altbewilligungErloschen ⟨2009, 3, 25⟩ true true = none := by
  decide

/-! ## Widerruf (§ 55 Abs 2) und Folgen (§ 55 Abs 3 und 4) -/

/-- § 55 Abs 2 Z 1: Liegt zwischen den beiden Mahnungen ein Zeitraum von wenigstens vier Wochen? Genau 28 Tage Abstand sind
offen (Lesart 3 im Kopf). -/
def mahnabstand28 (erste zweite : Datum) : Wertung :=
  if Datum.le (Datum.plusTage erste 29) zweite then .ja
  else if Datum.le (Datum.plusTage erste 28) zweite then .offen
  else .nein

/-- Die Tatsachen zu den sechs Widerrufsgründen. -/
structure Widerrufslage where
  /-- Die festgesetzte Betriebsvorschrift wird nicht eingehalten (auch nach den Mahnungen). -/
  betriebsvorschriftNichtEingehalten : Bool
  /-- Tag der ersten und der zweiten Mahnung zur Betriebsvorschrift; `none`: nicht gemahnt. -/
  mahnungenBetriebsvorschrift : Option (Datum × Datum)
  /-- Bei einer Überprüfung erteilte Anordnungen werden nicht befolgt, und die Behörde hat zweimal gemahnt. -/
  anordnungenNichtBefolgtTrotzZweierMahnungen : Bool
  /-- Die Anlage entspricht den Erfordernissen der Schifffahrt nicht. -/
  erfordernisseNichtErfuellt : Wertung
  /-- Öffentliche Interessen stehen entgegen. -/
  interessenEntgegen : Wertung
  /-- Erster Tag der durchgehenden Nichtbenützung; `none`: sie wird benützt. -/
  unbenuetztSeit : Option Datum
  /-- Liegen die Voraussetzungen des Erlöschens nach Abs 1 Z 5 vor? -/
  erloschenNachZ5 : Bool
  /-- Eine privatrechtliche Vereinbarung über die Grundstücke ist nicht zustande gekommen. Bei Anlagen nach § 52 Abs 1 muss sie
  spätestens zur Erteilung der Benützungsbewilligung vorliegen. -/
  vereinbarungFehlt : Bool
  /-- Eine solche Vereinbarung ist weggefallen. -/
  vereinbarungWeggefallen : Bool
  /-- Ergebnis von `ohneBewilligungsverfahren`. -/
  ausgenommen : Bool
  deriving DecidableEq, Repr

/-- § 55 Abs 2 SchFG: Ist die Bewilligung zu widerrufen? `none` vor der zitierten Fassung und für ausgenommene Anlagen.
@key 10012703/p55/abs2 -/
def zuWiderrufen (stichtag : Datum) (w : Widerrufslage) : Option Wertung :=
  if Datum.lt stichtag gueltigAb55 || w.ausgenommen then none
  else
    let z1 : Wertung := Wertung.und (Wertung.ofBool w.betriebsvorschriftNichtEingehalten)
      (match w.mahnungenBetriebsvorschrift with
        | some (a, b) => if Datum.le b stichtag then mahnabstand28 a b else .nein
        | none => .nein)
    let z4 := !w.erloschenNachZ5 &&
      (match w.unbenuetztSeit with | some t => Datum.lt (t.plusJahre 3) stichtag | none => false)
    some (Wertung.oder (Wertung.oder z1
      (Wertung.ofBool (w.anordnungenNichtBefolgtTrotzZweierMahnungen || z4 || w.vereinbarungFehlt ||
        w.vereinbarungWeggefallen)))
      (Wertung.oder w.erfordernisseNichtErfuellt w.interessenEntgegen))

/-- Eine Lage ohne Widerrufsgrund. -/
def musterLage : Widerrufslage :=
  { betriebsvorschriftNichtEingehalten := false, mahnungenBetriebsvorschrift := none,
    anordnungenNichtBefolgtTrotzZweierMahnungen := false, erfordernisseNichtErfuellt := .nein, interessenEntgegen := .nein, unbenuetztSeit := none,
    erloschenNachZ5 := false, vereinbarungFehlt := false, vereinbarungWeggefallen := false, ausgenommen := false }

/-- Betriebsvorschrift nicht eingehalten, mit zwei Mahnungen an den angegebenen Tagen. -/
def gemahnt (erste zweite : Datum) : Widerrufslage :=
  { musterLage with
    betriebsvorschriftNichtEingehalten := true
    mahnungenBetriebsvorschrift := some (erste, zweite) }

/-- § 55 Abs 2 Z 1: 29 Tage zwischen den Mahnungen genügen, 27 nicht, 28 sind offen; ohne Mahnungen und mit einer Mahnung nach
dem Stichtag kein Widerruf. -/
theorem mahnabstand :
    zuWiderrufen ⟨2026, 7, 1⟩ (gemahnt ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩) = some .ja ∧
    zuWiderrufen ⟨2026, 7, 1⟩ (gemahnt ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩) = some .offen ∧
    zuWiderrufen ⟨2026, 7, 1⟩ (gemahnt ⟨2026, 3, 2⟩ ⟨2026, 3, 29⟩) = some .nein ∧
    zuWiderrufen ⟨2026, 3, 15⟩ (gemahnt ⟨2026, 1, 2⟩ ⟨2026, 3, 30⟩) = some .nein ∧
    zuWiderrufen ⟨2026, 7, 1⟩ { musterLage with betriebsvorschriftNichtEingehalten := true } = some .nein := by decide

/-- § 55 Abs 2 Z 3 bis 6: Die Nichtbenützung muss mehr als drei Jahre dauern und zählt nicht, wenn die Anlage schon nach Abs 1 Z 5
erloschen ist; eine fehlende Vereinbarung genügt; die offene Wertung lässt den Widerruf offen. -/
theorem schfg_widerruf_grenzen :
    zuWiderrufen ⟨2026, 7, 1⟩ { musterLage with unbenuetztSeit := some ⟨2023, 7, 1⟩ } = some .nein ∧
    zuWiderrufen ⟨2026, 7, 2⟩ { musterLage with unbenuetztSeit := some ⟨2023, 7, 1⟩ } = some .ja ∧
    zuWiderrufen ⟨2026, 7, 2⟩ { musterLage with unbenuetztSeit := some ⟨2023, 7, 1⟩, erloschenNachZ5 := true } = some .nein ∧
    zuWiderrufen ⟨2026, 7, 1⟩ { musterLage with vereinbarungWeggefallen := true } = some .ja ∧
    zuWiderrufen ⟨2026, 7, 1⟩ { musterLage with interessenEntgegen := .offen } = some .offen ∧
    zuWiderrufen ⟨2026, 7, 1⟩ { musterLage with erfordernisseNichtErfuellt := .ja } = some .ja ∧
    zuWiderrufen ⟨2026, 7, 1⟩ { musterLage with vereinbarungWeggefallen := true, ausgenommen := true } = none := by decide

/-- § 55 Abs 4 SchFG: Muss der frühere Bewilligungsinhaber die Anlage beseitigen und den ursprünglichen Zustand
wiederherstellen? Nur nach Erlöschen oder Widerruf; ist die Beseitigung nicht möglich, unzweckmäßig oder wirtschaftlich
unzumutbar, ordnet stattdessen die Behörde Maßnahmen an (`some .nein` bei feststehender Unmöglichkeit).
@key 10012703/p55/abs4 -/
def beseitigungspflicht (stichtag : Datum) (beendet : Bool) (unmoeglich unzweckmaessig unzumutbar : Wertung) : Option Wertung :=
  if Datum.lt stichtag gueltigAb55 then none
  else some (Wertung.und (Wertung.ofBool beendet)
    (Wertung.nicht (Wertung.oder unmoeglich (Wertung.oder unzweckmaessig unzumutbar))))

/-- § 55 Abs 4: Ohne Ende der Bewilligung keine Pflicht, gleich wie die Zumutbarkeit liegt. -/
theorem keine_pflicht_ohne_ende (u v w : Wertung) : beseitigungspflicht ⟨2026, 7, 1⟩ false u v w = some .nein := by
  cases u <;> cases v <;> cases w <;> decide

/-- Beispiele zu den Ausgängen. -/
example : beseitigungspflicht ⟨2026, 7, 1⟩ true .nein .nein .nein = some .ja ∧
    beseitigungspflicht ⟨2026, 7, 1⟩ true .ja .nein .nein = some .nein ∧
    beseitigungspflicht ⟨2026, 7, 1⟩ true .nein .ja .nein = some .nein ∧
    beseitigungspflicht ⟨2026, 7, 1⟩ true .nein .nein .ja = some .nein ∧
    beseitigungspflicht ⟨2026, 7, 1⟩ true .offen .nein .nein = some .offen := by decide
example : beseitigungspflicht ⟨2026, 7, 1⟩ false .offen .nein .nein = some .nein := keine_pflicht_ohne_ende _ _ _

/-- § 55 Abs 3 SchFG: Mit der Bewilligung erlöschen alle für die Anlage gewährten Zwangsrechte. Ergebnis: Besteht ein gewährtes
Zwangsrecht noch? Ein offenes Ende lässt die Antwort offen.
@key 10012703/p55/abs3 -/
def zwangsrechtBesteht (gewaehrt : Bool) (bewilligungBeendet : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool gewaehrt) (Wertung.nicht bewilligungBeendet)

/-- § 55 Abs 3: Nach dem Ende der Bewilligung besteht kein Zwangsrecht mehr, auch wenn eines gewährt war. -/
theorem zwangsrecht_endet (g : Bool) : zwangsrechtBesteht g .ja = .nein := by
  cases g <;> decide

/-- § 55 Abs 3 mit Abs 1: Die Zwangsrechte einer wegen versäumter Bauvollendung erloschenen Bewilligung bestehen nicht mehr. -/
example : (erloschen ⟨2026, 4, 1⟩ { musterStand with fertig := none } .keine {}).map (zwangsrechtBesteht true) = some .nein := by
  decide
example : zwangsrechtBesteht true .ja = .nein := zwangsrecht_endet _
example : zwangsrechtBesteht true .nein = .ja ∧ zwangsrechtBesteht false .nein = .nein ∧
    zwangsrechtBesteht true .offen = .offen := by decide

end AustrianLawLean.SchFG.Anlagen
