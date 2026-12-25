import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.Unternehmer

/-!
# Offene Gesellschaft und Kommanditgesellschaft (§§ 105, 123, 125, 128, 160, 161, 164, 170 bis 173, 176 UGB)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. § 105 (`NOR40069821`), § 123 (`NOR40069839`),
§ 125 (`NOR40069841`), § 128 (`NOR40069844`), § 160 (`NOR40165292`), § 161 (`NOR40069901`), § 164
(`NOR40069904`), § 170 (`NOR40069910`), § 171 (`NOR40120183`), § 172 (`NOR40069912`), § 173
(`NOR40069913`), § 176 (`NOR40069916`).

Zitate:
* **§ 105 UGB:** „Eine offene Gesellschaft ist eine unter eigener Firma geführte Gesellschaft, bei der die
  Gesellschafter gesamthandschaftlich verbunden sind und bei keinem der Gesellschafter die Haftung
  gegenüber den Gesellschaftsgläubigern beschränkt ist. Die offene Gesellschaft ist rechtsfähig. Sie kann
  jeden erlaubten Zweck einschließlich freiberuflicher und land- und forstwirtschaftlicher Tätigkeit
  haben. Ihr gehören mindestens zwei Gesellschafter an.“
* **§ 123 UGB:** „(1) Die offene Gesellschaft entsteht mit der Eintragung in das Firmenbuch. (2) Handeln
  Gesellschafter oder zur Vertretung der Gesellschaft bestellte Personen nach Errichtung, aber vor
  Entstehung der Gesellschaft in deren Namen, so werden alle Gesellschafter daraus berechtigt und
  verpflichtet. Dies gilt auch dann, wenn ein handelnder Gesellschafter nicht, nicht allein oder nur
  beschränkt vertretungsbefugt ist, der Dritte den Mangel der Vertretungsmacht aber weder kannte noch
  kennen musste. Die Gesellschaft tritt mit Eintragung in das Firmenbuch in die Rechtsverhältnisse ein.“
* **§ 125 Abs 1 UGB:** „Zur Vertretung der Gesellschaft ist jeder Gesellschafter befugt (Einzelvertretung),
  wenn er nicht durch den Gesellschaftsvertrag davon ausgeschlossen ist.“
* **§ 128 UGB:** „Die Gesellschafter haften für die Verbindlichkeiten der Gesellschaft den Gläubigern als
  Gesamtschuldner unbeschränkt. Eine entgegenstehende Vereinbarung ist Dritten gegenüber unwirksam.“
* **§ 160 Abs 1 UGB:** „Scheidet ein Gesellschafter aus der Gesellschaft aus, so haftet er für ihre bis
  dahin begründeten Verbindlichkeiten nur, soweit sie vor Ablauf von fünf Jahren nach dem Ausscheiden
  fällig sind. Ansprüche daraus verjähren innerhalb der für die jeweilige Verbindlichkeit geltenden
  Verjährungsfrist, längstens jedoch in drei Jahren.“
* **§ 161 Abs 1 und 2 UGB:** „(1) Eine Kommanditgesellschaft ist eine unter eigener Firma geführte
  Gesellschaft, bei der die Haftung gegenüber den Gesellschaftsgläubigern bei einem Teil der Gesellschafter
  auf einen bestimmten Betrag (Haftsumme) beschränkt ist (Kommanditisten), beim anderen Teil dagegen
  unbeschränkt ist (Komplementäre). (2) Soweit dieser Abschnitt nichts anderes bestimmt, finden auf die
  Kommanditgesellschaft die für die offene Gesellschaft geltenden Vorschriften Anwendung.“
* **§ 164 Satz 1 UGB:** „Die Kommanditisten sind von der Führung der Geschäfte der Gesellschaft
  ausgeschlossen; sie können einer Handlung der unbeschränkt haftenden Gesellschafter nicht widersprechen,
  es sei denn, daß die Handlung über den gewöhnlichen Betrieb des Unternehmens der Gesellschaft
  hinausgeht.“
* **§ 170 UGB:** „Der Kommanditist ist als solcher nicht befugt, die Gesellschaft zu vertreten.“
* **§ 171 Abs 1 Satz 1 UGB:** „Der Kommanditist haftet den Gläubigern der Gesellschaft bis zur Höhe der im
  Firmenbuch eingetragenen Haftsumme unmittelbar; die Haftung ist ausgeschlossen, soweit die Einlage
  geleistet ist.“
* **§ 172 Abs 2 und 3 Satz 1 und 2 UGB:** „(2) Eine Vereinbarung der Gesellschafter, durch die einem
  Kommanditisten die Einlage erlassen oder gestundet wird, ist den Gläubigern gegenüber unwirksam. (3)
  Soweit die Einlage eines Kommanditisten zurückgezahlt wird, gilt sie den Gläubigern gegenüber als nicht
  geleistet. Das Gleiche gilt, soweit ein Kommanditist Gewinnanteile entnimmt, obwohl frühere
  Verlustzuweisungen noch nicht durch spätere Gewinne ausgeglichen wurden.“
* **§ 173 Abs 1 UGB:** „Wer in eine bestehende eingetragene Personengesellschaft als Kommanditist eintritt,
  haftet nach Maßgabe der §§ 171, 172 für die vor seinem Eintritte begründeten Verbindlichkeiten der
  Gesellschaft, ohne Unterschied, ob die Firma geändert wird oder nicht.“
* **§ 176 UGB:** „(1) Handeln Gesellschafter oder zur Vertretung der Gesellschaft bestellte Personen nach
  Errichtung, aber vor Entstehung der Gesellschaft in deren Namen, so haftet der Kommanditist für die in
  der Zeit bis zur Eintragung begründeten Verbindlichkeiten der Gesellschaft bis zur Höhe seiner
  Haftsumme. […] (2) Tritt ein Kommanditist in eine bestehende Personengesellschaft ein, so findet Abs. 1
  für die in der Zeit zwischen seinem Eintritt und seiner Eintragung in das Firmenbuch begründeten
  Verbindlichkeiten der Gesellschaft entsprechende Anwendung. § 171 Abs. 1 gilt sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (4. Dezember 2026): `ris.py judikatur "UGB §171"`, `"UGB §128"`, `"UGB §176"` und, weil die Rechtsprechung
zur Kommanditistenhaftung großteils unter der Vorgängernorm läuft, `"HGB §171"`, jeweils `--gericht Justiz`.

* **OGH RS0061943** (`ECLI:AT:OGH0002:1995:RS0061943`), zu § 171 Abs 1 HGB: »Wird die Einlage ganz oder
  teilweise dem Kommanditisten aus dem Gesellschaftsvermögen zurückgezahlt, lebt dessen Haftung gegenüber
  den Gesellschaftsgläubigern wieder auf.« Das ist, bezogen auf die Vorgängernorm, genau die Folge des
  § 172 Abs 3 UGB im Modell (`rueckzahlung_laesst_haftung_wiederaufleben`).
* **OGH RS0061999** (`ECLI:AT:OGH0002:1987:RS0061999`), zu § 171 HGB: »Den Kommanditisten trifft die
  Behauptungslast und Beweislast für den Ausschluß seiner Haftung wegen Leistung der Einlage.« Das
  Modell rechnet mit der tatsächlich geleisteten Einlage; der Beweis im Prozess liegt beim Kommanditisten.
* **OGH RS0112372** (`ECLI:AT:OGH0002:1999:RS0112372`), zu § 128 UGB: Gesellschafter einer
  Personenhandelsgesellschaft können mit dem Gläubiger eine neben die Gesellschafterhaftung tretende und
  darüber hinausgehende Haftungsvereinbarung treffen. Nicht modelliert.
* Zu § 176 UGB in der geltenden Fassung keine Treffer; zu § 171 UGB nur eine Entscheidung des OLG
  Innsbruck zur Auskunftspflicht (RI0000182). Zur Haftung vor der Eintragung ist daher keine
  Höchstgerichtsrechtsprechung zur geltenden Fassung gefunden.

## Befunde

* **Komplementär haftet immer voll (`komplementaer_haftet_voll`):** Wer unbeschränkt haftet (OG-Gesellschafter,
  Komplementär), haftet für jede Gesellschaftsschuld mit dem ganzen Privatvermögen, sowohl für Schulden aus
  der Zeit vor der Eintragung als auch danach (§ 128, § 123 Abs 2).
* **Kommanditist: Haftsumme als Grenze (`kommanditist_nie_mehr_als_haftsumme`):** Der Kommanditist haftet
  nie über seine Haftsumme hinaus, weder für Schulden vor noch nach der Eintragung.
* **Geleistete Einlage befreit (`einlage_befreit`):** Nach der Eintragung ist die Haftung des Kommanditisten
  ausgeschlossen, soweit die Einlage geleistet ist; hat er die Haftsumme voll eingezahlt, haftet er für
  neue Schulden gar nicht mehr persönlich. Hat er nichts eingezahlt, haftet er bis zur ganzen Haftsumme
  (`beispiel_haftung`).
* **Rückzahlung lässt die Haftung wieder aufleben (`rueckzahlung_laesst_haftung_wiederaufleben`):** Zahlt die
  Gesellschaft dem Kommanditisten Einlage zurück, haftet er in Höhe des zurückgezahlten Betrags wieder,
  aber nie über die Haftsumme hinaus (die Haftung ist ein Betrag zwischen null und der Haftsumme; der
  Satz zeigt die Monotonie, die Obergrenze folgt aus `kommanditist_nie_mehr_als_haftsumme`).
* **Vor der Eintragung nie weniger Haftung als danach (`nach_eintragung_nie_mehr_als_vor`):** Für Schulden bis
  zur Eintragung haftet der Kommanditist bis zur Haftsumme (§ 176 Abs 1), nach der Eintragung nur noch,
  soweit die Einlage nicht geleistet ist (§ 171 Abs 1). Im Modell gilt für die Gründungsphase (Abs 1,
  `Phase.vorEintragung`) die volle Haftsumme als Grenze; ob die geleistete Einlage dort angerechnet
  wird, sagt Abs 1 nicht ausdrücklich. Beim Eintritt in eine bestehende Gesellschaft (Abs 2) verweist
  Satz 2 dagegen auf § 171 Abs 1: Dort wird die geleistete Einlage angerechnet
  (`zwischen_eintritt_und_eintragung_wie_nach_eintragung`).
* **Kommanditist als solcher nie vertretungsbefugt (`kommanditist_nie_vertretungsbefugt`):** Der
  Kommanditist ist „als solcher“ nicht befugt, die KG zu vertreten (§ 170); eine Vollmacht außerhalb der
  Gesellschafterstellung bleibt davon unberührt (nicht modelliert). Das Widerspruchsrecht nach § 164
  (nur bei Handlungen über den gewöhnlichen Betrieb) steht in `kommanditistKannWiderspruch` und in
  `beispiel_rest`, nicht in diesem Satz.
* **KG braucht beide Arten (`kg_braucht_beide_arten`):** Nur wenn mindestens ein Komplementär und mindestens
  ein Kommanditist beteiligt sind, ist es eine KG; sonst bei lauter unbeschränkt Haftenden eine OG, bei
  lauter Kommanditisten weder noch.

* **Die Nachhaftung läuft ab der Eintragung ins Firmenbuch, nicht ab dem Ausscheiden (`nachhaftung_grenztage`):** Wer am 1. Jänner 2027
  ausscheidet und erst am 1. Juni 2027 eingetragen wird, haftet noch für eine am 1. Mai 2032 fällige Schuld.

**Annahmen:** (1) Beträge in Cent. Die Einlage, die auf die Haftsumme anzurechnen ist, steht in
`eingezahlt` (nach Abzug von `zurueckgezahlt`; mehr Rückzahlung als Einzahlung wird mit null bewertet).
(2) „innerhalb von fünf Jahren“ (§ 160 Abs 1) endet fünf Jahre nach dem Tag, an dem das Ausscheiden in das Firmenbuch eingetragen wird, am nach Benennung entsprechenden Tag (§ 902 Abs 2 ABGB; die Fälligkeit ist keine Handlung, ein freier Tag verschiebt nichts).

## Nicht modelliert

* Unterschied zwischen vereinbarter Pflichteinlage und eingetragener Haftsumme, Sacheinlagen und ihre
  Bewertung, nicht eingetragene Erhöhung der Haftsumme (§ 172 Abs 1), Erlass oder Stundung der Einlage
  (§ 172 Abs 2: gegenüber Gläubigern wirkungslos; im Modell zählt dann einfach keine Leistung),
  Gewinnentnahme trotz Verlust (§ 172 Abs 3 Satz 2), gutgläubiger Gewinnbezug (§ 172 Abs 4).
* Rechte der Gläubiger im Insolvenzverfahren (§ 171 Abs 2: der Masseverwalter übt das Recht aus).
* Ausnahmen der Nachhaftung (§ 160 Abs 3, 4), Verjährung, Eintritt in eine bestehende Gesellschaft als
  Komplementär, Geschäftsführung der Komplementäre, Gewinn und Verlust (§ 167), Auflösung und
  Ausscheiden, Anmeldung und Inhalt der Eintragung (§§ 106, 162), GmbH und Co KG, stille Gesellschaft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 105, 123, 125, 128, 160, 161, 164, 170 bis 173, 176 UGB, OGH RS0061943, RS0061999 | `kommanditist_nie_mehr_als_haftsumme`, `einlage_befreit`, `rueckzahlung_laesst_haftung_wiederaufleben`, `nach_eintragung_nie_mehr_als_vor`

namespace AustrianLawLean.UGB.Personengesellschaften

open AustrianLawLean.Grundlagen (Datum)

/-- Art der Beteiligung an einer OG oder KG. -/
inductive Art where
  /-- Gesellschafter einer OG oder Komplementär einer KG: Haftung unbeschränkt (§ 105, § 161 Abs 1). -/
  | unbeschraenkt
  /-- Kommanditist: Haftung auf die Haftsumme beschränkt (§ 161 Abs 1). -/
  | kommanditist
  deriving DecidableEq, Repr

/-- Ein Gesellschafter mit seiner Einlage. Beträge in Cent. -/
structure Gesellschafter where
  /-- Art der Beteiligung. -/
  art : Art
  /-- Haftsumme (nur Kommanditist; § 161 Abs 1, § 171 Abs 1: die im Firmenbuch eingetragene). -/
  haftsumme : Nat := 0
  /-- Auf die Einlage tatsächlich eingezahlt (§ 171 Abs 1: „soweit die Einlage geleistet ist“). -/
  eingezahlt : Nat := 0
  /-- Davon der Gesellschaft entnommen oder zurückgezahlt (§ 172 Abs 3: gilt als nicht geleistet). -/
  zurueckgezahlt : Nat := 0
  deriving DecidableEq, Repr

/-- Welche Gesellschaft liegt vor? -/
inductive Form where
  /-- Offene Gesellschaft (§ 105): zwei oder mehr Gesellschafter, alle unbeschränkt haftend. -/
  | og
  /-- Kommanditgesellschaft (§ 161): mindestens ein Komplementär und ein Kommanditist. -/
  | kg
  /-- Weder OG noch KG im Sinn dieser Normen (etwa nur ein Gesellschafter oder nur Kommanditisten). -/
  | keineOgKg
  deriving DecidableEq, Repr

/-- Zahl der Gesellschafter einer Art. -/
def anzahl (a : Art) (gs : List Gesellschafter) : Nat := gs.countP fun g => g.art == a

/-- § 105 Satz 1 und 4, § 161 Abs 1: Eine OG hat mindestens zwei Gesellschafter, bei denen keine Haftung
    beschränkt ist. Eine KG hat Kommanditisten und Komplementäre. Nur Kommanditisten, oder weniger als
    zwei Gesellschafter, ergeben keine OG oder KG. -/
def form (gs : List Gesellschafter) : Form :=
  if gs.length < 2 then .keineOgKg
  else if anzahl .kommanditist gs = 0 then .og
  else if anzahl .unbeschraenkt gs = 0 then .keineOgKg
  else .kg

/-- § 123 Abs 1, § 161 Abs 2: Die Gesellschaft entsteht mit der Eintragung in das Firmenbuch. -/
def gesellschaftBesteht (eingetragen : Bool) : Bool := eingetragen

/-- Zeitpunkt, in dem die Verbindlichkeit begründet wurde. -/
inductive Phase where
  /-- Nach Errichtung, aber vor Entstehung (Eintragung) im Namen der Gesellschaft (§ 123 Abs 2, § 176 Abs 1). -/
  | vorEintragung
  /-- Nach Eintragung der Gesellschaft (§ 128, § 171). -/
  | nachEintragung
  deriving DecidableEq, Repr

/-- Wie weit ein Gesellschafter den Gläubigern mit seinem Privatvermögen haftet. -/
inductive Haftung where
  /-- Unbeschränkt (§ 128). -/
  | unbeschraenkt
  /-- Höchstens bis zu diesem Betrag in Cent (§ 171, § 176). -/
  | hoechstens (betrag : Nat)
  deriving DecidableEq, Repr

/-- § 172 Abs 3: Die Einlage gilt nur als geleistet, soweit sie nicht zurückgezahlt wurde. -/
def wirksamGeleistet (g : Gesellschafter) : Nat := g.eingezahlt - g.zurueckgezahlt

/-- § 128 und § 171 Abs 1, § 176 Abs 1: Haftung eines Gesellschafters für Gesellschaftsschulden. Der
    unbeschränkt Haftende haftet unbeschränkt (§ 128, auch für Schulden bis zur Eintragung nach § 123
    Abs 2). Der Kommanditist haftet für Schulden bis zur Eintragung bis zur Haftsumme (§ 176 Abs 1) und
    danach bis zur Haftsumme, soweit nicht die Einlage geleistet ist (§ 171 Abs 1, § 172 Abs 3). -/
def haftung (g : Gesellschafter) (p : Phase) : Haftung :=
  match g.art with
  | .unbeschraenkt => .unbeschraenkt
  | .kommanditist =>
    match p with
    | .vorEintragung => .hoechstens g.haftsumme
    | .nachEintragung => .hoechstens (g.haftsumme - wirksamGeleistet g)

/-- Was ein Gläubiger mit einer Forderung von `forderung` Cent vom Gesellschafter höchstens verlangen kann. -/
def inanspruchnahme (h : Haftung) (forderung : Nat) : Nat :=
  match h with
  | .unbeschraenkt => forderung
  | .hoechstens b => min forderung b

/-- § 173 Abs 1: Wer als Kommanditist in eine bestehende eingetragene Gesellschaft eintritt, haftet für die
    vor seinem Eintritt begründeten Verbindlichkeiten nach Maßgabe der §§ 171, 172, also wie nach der
    Eintragung. -/
def haftungAltschuldenEintretender (g : Gesellschafter) : Haftung := haftung g .nachEintragung

/-- § 176 Abs 2: Für Verbindlichkeiten zwischen Eintritt und Eintragung des eintretenden Kommanditisten gilt
    Abs 1 entsprechend (bis zur Haftsumme), und „§ 171 Abs. 1 gilt sinngemäß“: Die Haftung ist
    ausgeschlossen, soweit die Einlage geleistet ist. Das Modell rechnet daher die wirksam geleistete
    Einlage ab, wie nach der Eintragung. -/
def haftungZwischenEintrittUndEintragung (g : Gesellschafter) : Haftung := haftung g .nachEintragung

/-- § 176 Abs 2 Satz 2: Zwischen Eintritt und Eintragung haftet der eintretende Kommanditist wie nach der
    Eintragung: höchstens die Haftsumme abzüglich der wirksam geleisteten Einlage; mit voll geleisteter
    Einlage gar nicht mehr. -/
theorem zwischen_eintritt_und_eintragung_wie_nach_eintragung (g : Gesellschafter)
    (h : g.art = .kommanditist) :
    haftungZwischenEintrittUndEintragung g = .hoechstens (g.haftsumme - wirksamGeleistet g) ∧
    (g.haftsumme ≤ wirksamGeleistet g →
      inanspruchnahme (haftungZwischenEintrittUndEintragung g) 1 = 0) := by
  refine ⟨by simp [haftungZwischenEintrittUndEintragung, haftung, h], fun hl => ?_⟩
  have : g.haftsumme - wirksamGeleistet g = 0 := by omega
  simp [haftungZwischenEintrittUndEintragung, haftung, h, inanspruchnahme, this]

/-- § 160 Abs 1 und 2: Der ausgeschiedene Gesellschafter haftet nur für Schulden, die „vor Ablauf von fünf Jahren nach dem
    Ausscheiden fällig sind“; die Frist „beginnt mit dem Ende des Tages, an dem das Ausscheiden des Gesellschafters in das
    Firmenbuch eingetragen wird“ (Abs 2). Eingaben sind der Tag der Eintragung (`eintragung`) und der Tag der Fälligkeit.
    Gerechnet bis zum nach Benennung entsprechenden Tag, einschließlich (§ 902 Abs 2 ABGB; die Fälligkeit ist keine
    Handlung, ein freier Tag verschiebt nichts). Eine Fälligkeit vor der Eintragung liegt in der Frist; die Haftung davor
    wird nicht verneint. Abs 3 und 4 sind nicht modelliert. -/
def ausgeschiedenerHaftet (eintragung faellig : Datum) : Bool := Datum.le faellig (eintragung.plusJahre 5)

/-- § 125 Abs 1, § 170: Zur Vertretung ist jeder unbeschränkt haftende Gesellschafter befugt, wenn ihn der
    Gesellschaftsvertrag nicht ausschließt; der Kommanditist als solcher nie. -/
def vertretungsbefugt (g : Gesellschafter) (vertraglichAusgeschlossen : Bool) : Bool :=
  match g.art with
  | .unbeschraenkt => !vertraglichAusgeschlossen
  | .kommanditist => false

/-- § 164: Der Kommanditist kann einer Handlung der unbeschränkt Haftenden nur widersprechen, wenn sie über den
    gewöhnlichen Betrieb des Unternehmens hinausgeht. -/
def kommanditistKannWiderspruch (ausserordentlich : Bool) : Bool := ausserordentlich

/-- § 105 Satz 4, § 161 Abs 1: Eine KG hat mindestens einen Komplementär und mindestens einen Kommanditisten
    (und damit mindestens zwei Gesellschafter). -/
theorem kg_braucht_beide_arten (gs : List Gesellschafter) (h : form gs = .kg) :
    2 ≤ gs.length ∧ anzahl .kommanditist gs ≠ 0 ∧ anzahl .unbeschraenkt gs ≠ 0 := by
  unfold form at h
  by_cases h1 : gs.length < 2
  · simp [h1] at h
  · by_cases h2 : anzahl .kommanditist gs = 0
    · simp [h1, h2] at h
    · by_cases h3 : anzahl .unbeschraenkt gs = 0
      · simp [h1, h2, h3] at h
      · exact ⟨by omega, h2, h3⟩

/-- § 128: Der unbeschränkt haftende Gesellschafter haftet für jede Forderung voll, vor und nach der Eintragung. -/
theorem komplementaer_haftet_voll (g : Gesellschafter) (h : g.art = .unbeschraenkt) (p : Phase)
    (forderung : Nat) : inanspruchnahme (haftung g p) forderung = forderung := by
  cases p <;> simp [haftung, h, inanspruchnahme]

/-- § 161 Abs 1, § 171 Abs 1, § 176 Abs 1: Der Kommanditist haftet nie über seine Haftsumme hinaus. -/
theorem kommanditist_nie_mehr_als_haftsumme (g : Gesellschafter) (h : g.art = .kommanditist) (p : Phase)
    (forderung : Nat) : inanspruchnahme (haftung g p) forderung ≤ g.haftsumme := by
  cases p <;> simp [haftung, h, inanspruchnahme] <;> omega

/-- § 171 Abs 1: Hat der Kommanditist seine Einlage mindestens in Höhe der Haftsumme geleistet (und nicht
    zurückerhalten), haftet er nach der Eintragung für neue Schulden nicht mehr. -/
theorem einlage_befreit (g : Gesellschafter) (h : g.art = .kommanditist)
    (hl : g.haftsumme ≤ wirksamGeleistet g) (forderung : Nat) :
    inanspruchnahme (haftung g .nachEintragung) forderung = 0 := by
  have : g.haftsumme - wirksamGeleistet g = 0 := by omega
  simp [haftung, h, inanspruchnahme, this]

/-- § 172 Abs 3 Satz 1: Je mehr Einlage zurückgezahlt wird, desto mehr haftet der Kommanditist wieder, nie
    weniger. -/
theorem rueckzahlung_laesst_haftung_wiederaufleben (g : Gesellschafter) (h : g.art = .kommanditist)
    (z z' : Nat) (hz : z ≤ z') (forderung : Nat) :
    inanspruchnahme (haftung { g with zurueckgezahlt := z } .nachEintragung) forderung ≤
      inanspruchnahme (haftung { g with zurueckgezahlt := z' } .nachEintragung) forderung := by
  simp [haftung, h, inanspruchnahme, wirksamGeleistet]
  omega

/-- Nach der Eintragung haftet niemand mehr als für Schulden bis zur Eintragung: Der Kommanditist haftet
    für Schulden nach der Eintragung höchstens so viel wie für Schulden bis zur Eintragung (Haftsumme),
    der unbeschränkt Haftende gleich viel. -/
theorem nach_eintragung_nie_mehr_als_vor (g : Gesellschafter) (forderung : Nat) :
    inanspruchnahme (haftung g .nachEintragung) forderung ≤
      inanspruchnahme (haftung g .vorEintragung) forderung := by
  cases hk : g.art <;> simp [haftung, hk, inanspruchnahme] <;> omega

/-- § 170: Der Kommanditist ist als solcher (in dieser Eigenschaft) nie vertretungsbefugt, auch nicht wenn der Vertrag ihn nicht
    ausschließt. -/
theorem kommanditist_nie_vertretungsbefugt (g : Gesellschafter) (h : g.art = .kommanditist) (a : Bool) :
    vertretungsbefugt g a = false := by
  simp [vertretungsbefugt, h]

/-- § 160 Abs 1: Wird die Schuld nach Ablauf von fünf Jahren fällig, haftet der Ausgeschiedene nicht mehr. -/
theorem nachhaftung_endet (a f : Datum) (h : Datum.lt (a.plusJahre 5) f = true) : ausgeschiedenerHaftet a f = false := by
  simp [ausgeschiedenerHaftet, Datum.le_eq_false_of_lt _ _ h]

/-- § 160 Abs 1 und 2, Grenztage: Eintragung am 10. März 2027; fällig am 10. März 2032 haftet er noch, am 11. März nicht. Ein
    am 1. Jänner 2027 Ausgeschiedener, der erst am 1. Juni eingetragen wird, haftet für eine am 1. Mai 2032 fällige Schuld; eine
    vor der Eintragung fällige Schuld fällt ebenfalls darunter. -/
theorem nachhaftung_grenztage :
    ausgeschiedenerHaftet ⟨2027, 3, 10⟩ ⟨2032, 3, 10⟩ = true ∧ ausgeschiedenerHaftet ⟨2027, 3, 10⟩ ⟨2032, 3, 11⟩ = false ∧
    ausgeschiedenerHaftet ⟨2027, 6, 1⟩ ⟨2032, 5, 1⟩ = true ∧ ausgeschiedenerHaftet ⟨2027, 6, 1⟩ ⟨2027, 2, 1⟩ = true := by
  decide

/-- Ein Gesellschafter mit Haftsumme 50 000 Euro, davon 20 000 Euro eingezahlt, 5 000 Euro zurückgezahlt. -/
def beispielKommanditistin : Gesellschafter :=
  { art := .kommanditist, haftsumme := 5000000, eingezahlt := 2000000, zurueckgezahlt := 500000 }

/-- Die drei Formen sind erreichbar: zwei Vollhafter bilden eine OG, ein Komplementär mit einer
    Kommanditistin eine KG; eine Gesellschafterin allein oder lauter Kommanditisten keine OG oder KG. -/
theorem formen :
    form [{ art := .unbeschraenkt }, { art := .unbeschraenkt }] = .og ∧
    form [{ art := .unbeschraenkt }, beispielKommanditistin] = .kg ∧
    form [{ art := .unbeschraenkt }] = .keineOgKg ∧
    form [beispielKommanditistin, beispielKommanditistin] = .keineOgKg ∧
    form [] = .keineOgKg := by
  decide

/-- Haftung der Beispiel-Kommanditistin (Haftsumme 50 000 Euro, wirksam geleistet 15 000 Euro): Für
    Schulden bis zur Eintragung bis zu 50 000 Euro, danach bis zu 35 000 Euro; der Komplementär haftet
    stets unbeschränkt. Mit voll geleisteter Einlage keine Haftung nach der Eintragung, mit nichts
    eingezahlt die ganze Haftsumme. Ein Gläubiger mit 80 000 Euro Forderung erhält von ihr höchstens
    35 000 Euro. -/
theorem beispiel_haftung :
    haftung beispielKommanditistin .vorEintragung = .hoechstens 5000000 ∧
    haftung beispielKommanditistin .nachEintragung = .hoechstens 3500000 ∧
    haftung { art := .unbeschraenkt } .nachEintragung = .unbeschraenkt ∧
    haftung { beispielKommanditistin with eingezahlt := 5000000, zurueckgezahlt := 0 } .nachEintragung =
      .hoechstens 0 ∧
    haftung { beispielKommanditistin with eingezahlt := 0, zurueckgezahlt := 0 } .nachEintragung =
      .hoechstens 5000000 ∧
    inanspruchnahme (haftung beispielKommanditistin .nachEintragung) 8000000 = 3500000 ∧
    inanspruchnahme (haftung beispielKommanditistin .nachEintragung) 1000000 = 1000000 := by
  decide

/-- Eintritt, Entstehung, Nachhaftung und Vertretung in Beispielen. -/
theorem beispiel_rest :
    gesellschaftBesteht true = true ∧ gesellschaftBesteht false = false ∧
    haftungAltschuldenEintretender beispielKommanditistin = .hoechstens 3500000 ∧
    haftungZwischenEintrittUndEintragung beispielKommanditistin = .hoechstens 3500000 ∧
    haftungZwischenEintrittUndEintragung { beispielKommanditistin with eingezahlt := 0 } =
      .hoechstens 5000000 ∧
    ausgeschiedenerHaftet ⟨2027, 3, 10⟩ ⟨2032, 3, 10⟩ = true ∧ ausgeschiedenerHaftet ⟨2027, 3, 10⟩ ⟨2032, 3, 11⟩ = false ∧
    vertretungsbefugt { art := .unbeschraenkt } false = true ∧
    vertretungsbefugt { art := .unbeschraenkt } true = false ∧
    vertretungsbefugt beispielKommanditistin false = false ∧
    kommanditistKannWiderspruch true = true ∧ kommanditistKannWiderspruch false = false := by
  decide

/-- Eine KG, die ein Unternehmen betreibt, ist Unternehmer (§ 1 UGB). Das Modell von `UGB.Unternehmer`
    führt die KG nicht unter den Rechtsformen des § 2 UGB, sondern als „sonstige“. -/
theorem kg_mit_betrieb_ist_unternehmer :
    Unternehmer.istUnternehmer { rechtsform := .sonstige, dauerhafteOrganisation := true } = true := by
  decide

end AustrianLawLean.UGB.Personengesellschaften
