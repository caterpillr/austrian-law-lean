import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.IO.Schlussverteilung
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Was im Sanierungsplan stehen darf: Pfandgläubiger, Gleichbehandlung, Sonderabsprachen, Bürgen (§§ 149, 150, 150a, 151 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 149 (`NOR40117973`), § 150 (`NOR40117974`), § 150a (`NOR40118032`), § 151 (`NOR40117975`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Ausfall des Pfandgläubigers (§ 132 Abs 6) in `IO.Schlussverteilung` (`ausfallCent`), Klagefrist (§ 110) in `IO.Pruefungsprozess`, qualifizierter Verzug (§ 156a) in `IO.SanierungsplanVerzug`, Wirkung für Gesellschafter und Erben (§ 164 Abs 2, `NOR40117997`).

* **§ 149 Abs 1:** Pfand- und Eigentumsrechte „werden durch den Sanierungsplan nicht berührt“. Nach der Bestätigung sind die gesicherten Forderungen aber „mit dem Wert der Sache begrenzt“. Mit dem Ausfall nimmt der Pfandgläubiger am Plan teil, solange er nicht feststeht, mit dem „mutmaßlichen Ausfall“.
* **§ 150 Abs 1:** „Massegläubiger müssen voll befriedigt werden.“
* **§ 150 Abs 2:** Insolvenzgläubiger müssen „gleich behandelt werden“. Eine Ausnahme braucht die Mehrheit der anwesenden Zurückgesetzten und „wenigstens drei Viertel“ ihrer Forderungssumme.
* **§ 150 Abs 3 und 4:** Beträge für bestrittene Forderungen sind sicherzustellen.
* **§ 150a:** Eine Vereinbarung, die einem Gläubiger „besondere Vorteile“ einräumt, „ist ungültig“; das Geleistete kann „binnen drei Jahren zurückgefordert werden“.
* **§ 151:** Rechte gegen Bürgen und Mitschuldner können „ohne ausdrückliche Zustimmung der Berechtigten“ nicht beschränkt werden.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 149 6/8, § 150 2/25, § 150a 1/0, § 151 0/7; VwGH zur IO: §§ 149, 150 und 151 je 2, § 150a 0; VfGH je 0. Je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen; dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO), daneben galt die Ausgleichsordnung (AO); Rechtssätze dazu sind so gekennzeichnet. Im Volltext gelesen: 17 Ob 12/20v, 9 Ob 17/15p, 3 Ob 214/25d, 3 Ob 22/20m, 8 Ob 83/16p, 8 Ob 85/11z, 8 Ob 53/08i, 8 Ob 59/05t, 8 Ob 21/88, 2 Ob 83/25g.

* **OGH 17 Ob 12/20v, RS0133574, RS0133806** (2021): Es zählt der Wert der Sache am Tag der Bestätigung, abzüglich der Forderungen mit besserem Rang. Der Schuldner kann das einwenden, ohne diese bezahlt zu haben, er muss es aber beweisen. Gelöscht wird das Pfandrecht erst, wenn die Quote ganz bezahlt ist. Bei qualifiziertem Verzug fällt die Grenze weg.
* **OGH 9 Ob 17/15p, RS0130517** (2015): Der Schuldner kann sich »nur dann erfolgreich« wehren, wenn er schon bis zum Wert bezahlt und die Löschung erwirkt hat. 17 Ob 12/20v teilt das nicht.
* **OGH 3 Ob 214/25d, RS0142754, RS0142755** (2026, zum Zahlungsplan): Für abgetretene Mieten gibt es keine solche Grenze. Hat eine Bank Hypothek und Mietzinsabtretung, bekommt sie die Mieten und trotzdem den vollen Wert der Liegenschaft.
* **OGH 8 Ob 21/88, RS0065236** (zur KO, 1988): Eine Quote nur für »festgestellte« Forderungen verletzt die Gleichbehandlung, auch wenn es nur ein Schreibfehler war.
* **OGH 8 Ob 59/05t, RS0120104** (zur KO, 2005): Bestreitet nur der Schuldner, ist eine vollstreckbare Forderung zu bezahlen, eine andere sicherzustellen.
* **OGH 8 Ob 53/08i, RS0123577** (zur KO, 2008): Als Nebenbemerkung: Ohne Anmeldung oder ohne rechtzeitige Klage gibt es keine Sicherstellung. Stellt sich die Forderung später als richtig heraus, »drohen dem Schuldner aber die Verzugsfolgen«.
* **OGH 8 Ob 83/16p, RS0131228** (2016, zum Zahlungsplan): Die Klage nach § 150 Abs 4 ist erst nach der rechtskräftigen Bestätigung möglich. **8 Ob 85/11z, RS0128039** (2012): Lehnt das Gericht ab, für die Sicherstellung nach Abs 3 zu sorgen, gibt es kein Rechtsmittel.
* **OGH RS0051975, RS0043288, RS0051976** (zu KO und AO): Die Sonderabsprache ist unheilbar ungültig, das Gericht beachtet das von sich aus, und auch die Bestätigung ändert daran nichts. **RS0051928** (zur AO): Sie muss mit Blick auf den Plan getroffen sein.
* **OGH 2 Ob 83/25g, RS0135519** (2025): § 150a gilt nicht, »wenn feststeht, dass es - etwa wegen Versagung der Bestätigung - zu keinem Sanierungsplan kommt«.
* **OGH RS0032057** (zur KO): Der Bürge haftet weiter »bis zur vollen Befriedigung«. **RS0112372** (zur KO): Auch ein Gesellschafter, der sich eigens verbürgt hat, kann sich nicht auf den Plan der Gesellschaft berufen.
* **VwGH 2011/08/0022** (2012) und **Ra 2019/08/0180** (2020; von beiden nur die Rechtssätze gelesen): § 164 Abs 2 ist eine Ausnahme von § 151 für unbeschränkt haftende Gesellschafter. Wer als Geschäftsführer für Abgaben oder Beiträge haftet, hat vom Plan der Gesellschaft nichts.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP: Für die Grenze des § 149 kommt es auf den Wert bei der Bestätigung an.

## Befunde

* **Drei Viertel der Summe sind viel** (`io_plan_ungleich`): Gezählt wird bei der Summe gegen alle anwesenden Zurückgesetzten, auch gegen die ohne Stimmrecht.
* **Der Bürge zahlt weiter alles** (`io_plan_buerge`): Der Plan hilft dem Schuldner, nicht dem Bürgen.
* **Ein heimlicher Aufschlag muss zurück** (`io_plan_absprache`, `io_plan_rueckforderung`).

## Auslegung

* **Beginn der drei Jahre** (§ 150a Satz 2): Das Gesetz nennt ihn nicht. Das Modell zählt ab der Leistung. Fällt das Ende auf einen Samstag, Sonntag oder Feiertag, zählt noch der nächste Werktag (RS0017550, `Grundlagen.Fristende`).
* **Entgelt für die Forderung** (§ 150a Satz 3): Der Satz nimmt nur das angemessene Entgelt aus. Als Vorteil kommt daher nur ein höheres in Betracht, und nur, wenn es im Hinblick auf den Plan versprochen wird. Ein zu niedriges ist keiner.
* **Bestrittene Forderung und Klagefrist** (§ 150 Abs 3): Maßgeblich ist der Tag der Sanierungsplantagsatzung. Für eine Klage, die zu spät, aber noch vor der Tagsatzung eingebracht wurde, antwortet das Modell `offen` (siehe Spannungen).
* **Bestrittene Forderung mit Titel** (§ 150 Abs 3, § 110 Abs 2): Klagt der Bestreitende nicht rechtzeitig, zählt sie bei der Verteilung wie eine unbestrittene (§ 131 Abs 4). Für den Sanierungsplan steht das nicht im Gesetz; das Modell antwortet `offen`.
* **Mitschuldner mit eigener Zustimmung** (§ 151): Wie weit seine Haftung sinkt, hängt davon ab, wozu der Gläubiger zugestimmt hat. Der Betrag ist eine Eingabe.
* **Gesellschafter und Erben** (§ 164 Abs 2): Der Plan kommt ihnen zugute, soweit er nichts anderes bestimmt. Diese Ausnahme ist nur berücksichtigt, damit die Antwort zu § 151 stimmt.

## Spannungen

### Wert der Pfandsache: Einwand auch ohne vorherige Zahlung und Löschung
**Art:** Höchstgericht

**Wortlaut:** § 149 Abs 1 (`NOR40117973`): „Wird der Sanierungsplan bestätigt, so sind die gesicherten Forderungen mit dem Wert der Sache begrenzt, an der Absonderungsrechte bestehen.“

**Rechtsprechung:** OGH 9 Ob 17/15p, RS0130517 (2015): Der Schuldner kann einer Hypothekarklage »nur dann erfolgreich entgegentreten, wenn er die gesicherten Forderungen bis zum Wert des Absonderungsguts beglichen und die Löschung des Liegenschaftspfandrechts erwirkt hat«. OGH 17 Ob 12/20v, RS0133806 (2021): Er kann es einwenden, »ohne dass er vorrangige Forderungen tatsächlich beglichen haben müsste«.

**Modell:** `ausPfandCent` folgt der jüngeren Entscheidung (`io_plan_pfandwert`).

### Abgetretene Mieten sind nicht begrenzt
**Art:** Einschränkung

**Wortlaut:** § 149 Abs 1 (`NOR40117973`): „so sind die gesicherten Forderungen mit dem Wert der Sache begrenzt“.

**Rechtsprechung:** OGH 3 Ob 214/25d, RS0142754 (2026): Bei abgetretenen laufenden Mietzinsen gibt es »keine „Sache“ iSd § 149 Abs 1 IO, mit deren Wert das Absonderungsrecht begrenzt sein könnte«.

**Modell:** `ausPfandCent` lässt die Grenze bei abgetretenen Mieten weg (`io_plan_pfandwert`).

### Verspätete Klage vor der Tagsatzung
**Art:** Einschränkung

**Wortlaut:** § 150 Abs 3 (`NOR40117974`): „oder wenn die Klage bis zur Sanierungsplantagsatzung angebracht worden ist“.

**Rechtsprechung:** OGH 8 Ob 53/08i, RS0123577 (zur KO, 2008): Keine Sicherstellung, wenn der Gläubiger »die Klage nicht (fristgerecht) einbringt«. Das ist eine Nebenbemerkung; ob es auch für eine verspätete Klage noch vor der Tagsatzung gilt, war dort nicht zu entscheiden.

**Modell:** `behandlung` antwortet für diesen Fall `offen` (`io_plan_bestritten`).

## Zeitlicher Bereich

* §§ 149 bis 151 gelten so, wenn der Antrag auf einen Sanierungsplan nach dem 30. Juni 2010 eingelangt ist (§ 273 Abs 5, `NOR40118062`; `IO.SanierungsplanAntrag.neuesRecht`). Davor kannte § 149 (`NOR12040958`) die Grenze mit dem Wert der Sache nicht; die Sonderabsprachen standen in § 150 Abs 5 KO (`NOR40073778`). Die Funktionen kennen diesen Stichtag nicht.

## Nicht modelliert

* Bürgen, die nur für einen Teil der Schuld haften, und wie Zahlungen dann aufgeteilt werden (RS0017354). Ansprüche des Verwalters (§ 149 Abs 2, Verweis auf § 125), Forderungen mit Rang nach § 56, weitergehende Ersatzansprüche nach § 150a, Sicherheiten von dritter Seite.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 149, 150, 150a, 151 IO (Pfand und Ausfall, Gleichbehandlung, bestrittene Forderungen, Sonderabsprachen, Bürgen), OGH 17 Ob 12/20v, 3 Ob 214/25d, 8 Ob 53/08i, 2 Ob 83/25g | `io_plan_pfandwert`, `io_plan_loeschung`, `io_plan_ausfall`, `io_plan_masse_voll`, `io_plan_ungleich`, `io_plan_bestritten`, `io_plan_freiwerden`, `io_plan_absprache`, `io_plan_rueckforderung`, `io_plan_buerge`

namespace AustrianLawLean.IO.SanierungsplanInhalt

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Schlussverteilung (ausfallCent)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Quote einer Forderung in Cent. `promille`: 200 für 20 %. -/
def quoteCent (forderung promille : Nat) : Nat := forderung * promille / 1000

/-! ## Pfandgläubiger (§ 149) -/

/-- Woran das Pfandrecht besteht. -/
inductive Sicherheit where
  /-- An einer Sache, etwa einer Liegenschaft. `wert`: Verkehrswert am Tag der Bestätigung. `vorrang`: Forderungen mit besserem Rang an diesem Tag. -/
  | sache (wert vorrang : Nat)
  /-- An laufenden Mietzinsen, die abgetreten sind. `eingegangen`: Betrag, der eingegangen ist. -/
  | mieten (eingegangen : Nat)
  deriving DecidableEq, Repr

/-- § 149 Abs 1 Satz 1 und 2 mit 17 Ob 12/20v und 3 Ob 214/25d: Wie viel kann der Gläubiger aus dem Pfand höchstens holen, in Cent? `bestaetigt`: Der Plan ist bestätigt; vorher gibt es keine Grenze. `verzug`: Der Schuldner ist ihm gegenüber in qualifiziertem Verzug (§ 156a); dann fällt die Grenze weg.
    * @key p149/abs1/satz1
    * @key p149/abs1/satz2
    * @nicht-modelliert p149/abs2: Ansprüche des Verwalters, Verweis auf § 125. -/
def ausPfandCent (forderung : Nat) (bestaetigt verzug : Bool) : Sicherheit → Nat
  | .sache wert vorrang => if bestaetigt && !verzug then min forderung (wert - vorrang) else forderung
  | .mieten eingegangen => min forderung eingegangen

/-- Haus 300.000 Euro wert, 250.000 Euro haben besseren Rang, Forderung 100.000 Euro: Aus dem Haus gibt es höchstens 50.000 Euro. Reicht der Vorrang über den Wert, gibt es nichts. Ohne bestätigten Plan gilt die Grenze nicht. -/
theorem io_plan_pfandwert :
    let p := ausPfandCent 10000000
    p true false (.sache 30000000 25000000) = 5000000 ∧ p true false (.sache 30000000 31000000) = 0 ∧ p true false (.sache 30000000 10000000) = 10000000 ∧ p true true (.sache 30000000 25000000) = 10000000 ∧ p true false (.mieten 700000) = 700000 ∧ p true false (.mieten 12000000) = 10000000 ∧ p true true (.mieten 700000) = 700000 ∧ p false false (.sache 30000000 25000000) = 10000000 := by
  decide

/-- 17 Ob 12/20v, RS0133574: Kann der Schuldner jetzt die Löschung des Pfandrechts verlangen? `quoteBezahlt`: Der Gläubiger hat seine ganze Quote. `pfandteilBezahlt`: Er hat auch den Betrag nach `ausPfandCent`. -/
def loeschung (quoteBezahlt pfandteilBezahlt : Bool) : Ausgang := if quoteBezahlt && pfandteilBezahlt then .besteht else .ausgeschlossen

/-- Solange noch Raten offen sind, bleibt es im Grundbuch. -/
theorem io_plan_loeschung : loeschung true true = .besteht ∧ loeschung false true = .ausgeschlossen ∧ loeschung true false = .ausgeschlossen := by
  decide

/-- § 149 Abs 1 Satz 3: Was der teilweise gesicherte Gläubiger nach dem Plan bekommt, in Cent. `erloes`: der Erlös aus dem Pfand, und solange er nicht feststeht, der erwartete.
    * @key p149/abs1/satz3 -/
def planbetragCent (forderung promille : Nat) (endgueltig : Option Nat) (erwartet : Nat) : Nat := quoteCent (ausfallCent forderung (endgueltig.getD erwartet)) promille

/-- 100.000 Euro Forderung, 70.000 Euro aus dem Pfand erwartet, Quote 20 %: 6.000 Euro. Bringt das Pfand am Ende nur 50.000 Euro, sind es 10.000 Euro. -/
theorem io_plan_ausfall : planbetragCent 10000000 200 none 7000000 = 600000 ∧ planbetragCent 10000000 200 (some 5000000) 7000000 = 1000000 ∧ planbetragCent 10000000 200 (some 12000000) 7000000 = 0 := by
  decide

/-! ## Gleichbehandlung (§ 150 Abs 1 und 2) -/

/-- § 150 Abs 1: Bekommen alle Massegläubiger ihr ganzes Geld? Je Forderung: geschuldet und nach dem Plan gezahlt.
    * @key p150/abs1 -/
def masseVoll (forderungen : List (Nat × Nat)) : Bool := forderungen.all fun f => f.1 ≤ f.2

/-- Bei Massegläubigern gibt es keine Quote. -/
theorem io_plan_masse_voll : masseVoll [(500000, 500000), (100000, 100000)] = true ∧ masseVoll [(500000, 500000), (100000, 99999)] = false := by
  decide

/-- Ein Gläubiger, der nach dem Plan schlechter gestellt wird und bei der Tagsatzung anwesend ist. Forderung in Cent. -/
structure Zurueckgesetzter where
  /-- Seine Forderung. -/
  forderung : Nat
  /-- Er ist stimmberechtigt. -/
  stimmberechtigt : Bool
  /-- Er stimmt der Schlechterstellung zu. -/
  stimmtZu : Bool
  deriving DecidableEq, Repr

/-- § 150 Abs 2 Satz 2: Ist die ungleiche Behandlung zulässig? Gebraucht werden mehr als die Hälfte der stimmberechtigten Zurückgesetzten und mindestens drei Viertel der Forderungen aller anwesenden Zurückgesetzten.
    * @key p150/abs2/satz1
    * @key p150/abs2/satz2 -/
def ungleichZulaessig (anwesend : List Zurueckgesetzter) : Bool :=
  let ja := anwesend.filter fun z => z.stimmberechtigt && z.stimmtZu
  decide ((anwesend.filter (·.stimmberechtigt)).length < 2 * ja.length) && decide (3 * (anwesend.map (·.forderung)).sum ≤ 4 * (ja.map (·.forderung)).sum)

/-- Zwei von dreien mit genau drei Viertel der Summe genügen. Fehlt ein Cent oder stimmt nur die Hälfte zu, genügt es nicht. Ist kein Zurückgesetzter da, geht es gar nicht. -/
theorem io_plan_ungleich :
    let ja := fun n => (⟨n, true, true⟩ : Zurueckgesetzter)
    let nein := fun n => (⟨n, true, false⟩ : Zurueckgesetzter)
    ungleichZulaessig [ja 400, ja 350, nein 250] = true ∧ ungleichZulaessig [ja 400, ja 349, nein 251] = false ∧ ungleichZulaessig [ja 900, nein 100] = false ∧ ungleichZulaessig [ja 750, ⟨250, false, true⟩] = true ∧ ungleichZulaessig [ja 740, ⟨260, false, true⟩] = false ∧ ungleichZulaessig [] = false := by
  decide

/-! ## Bestrittene Forderungen (§ 150 Abs 3 und 4) -/

/-- Wie eine Forderung im Verfahren steht. -/
inductive Stand where
  /-- Festgestellt und auch vom Schuldner nicht bestritten. -/
  | unbestritten
  /-- Vom Verwalter oder einem Gläubiger bestritten, ohne Titel. `fristEnde`: letzter Tag der Klagefrist, ein freier Tag schon berücksichtigt. `klage`: Tag der Klage. -/
  | bestritten (fristEnde : Datum) (klage : Option Datum)
  /-- Vom Verwalter oder einem Gläubiger bestritten, obwohl es dafür einen Titel gibt. Dann muss der Bestreitende klagen (§ 110 Abs 2). `fristEnde`: letzter Tag seiner Klagefrist. `klage`: Tag seiner Klage. -/
  | bestrittenMitTitel (fristEnde : Datum) (klage : Option Datum)
  /-- Nur vom Schuldner bestritten. `vollstreckbar`: Der Gläubiger hat dafür schon einen Titel. -/
  | nurVomSchuldner (vollstreckbar : Bool)
  /-- Gar nicht angemeldet. -/
  | nichtAngemeldet
  deriving DecidableEq, Repr

/-- Was mit dem Betrag geschieht, der nach dem Plan auf sie entfällt. -/
inductive Behandlung where
  /-- Er ist zu bezahlen. -/
  | zahlen
  /-- Er ist sicherzustellen, im selben Ausmaß und zu denselben Terminen. -/
  | sicherstellen
  /-- Keines von beiden. Ist die Forderung doch richtig, drohen dem Schuldner aber die Verzugsfolgen (RS0123577). -/
  | aufEigenesRisiko
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 150 Abs 3 und 4 mit RS0120104 und RS0123577: Stand bei der Sanierungsplantagsatzung.
    * @key p150/abs3
    * @key p150/abs4/satz1 -/
def behandlung (tagsatzung : Datum) : Stand → Behandlung
  | .unbestritten | .nurVomSchuldner true => .zahlen
  | .bestritten fristEnde klage =>
    if Datum.le tagsatzung fristEnde || klage.any (Datum.le · fristEnde) then .sicherstellen
    else if klage.any (Datum.le · tagsatzung) then .offen else .aufEigenesRisiko
  | .bestrittenMitTitel fristEnde klage => if Datum.le tagsatzung fristEnde || klage.any (Datum.le · fristEnde) then .sicherstellen else .offen
  | .nurVomSchuldner false => .sicherstellen
  | .nichtAngemeldet => .aufEigenesRisiko

/-- Tagsatzung am 10. Juni 2027. Läuft die Klagefrist an diesem Tag noch oder wurde rechtzeitig geklagt, ist sicherzustellen. Bei einer verspäteten Klage vor der Tagsatzung ist es offen, ebenso, wenn es einen Titel gibt und der Bestreitende nicht rechtzeitig geklagt hat. -/
theorem io_plan_bestritten :
    let b := behandlung ⟨2027, 6, 10⟩
    b .unbestritten = .zahlen ∧ b (.bestritten ⟨2027, 6, 10⟩ none) = .sicherstellen ∧ b (.bestritten ⟨2027, 6, 9⟩ none) = .aufEigenesRisiko ∧ b (.bestritten ⟨2027, 6, 1⟩ (some ⟨2027, 6, 1⟩)) = .sicherstellen ∧ b (.bestritten ⟨2027, 6, 1⟩ (some ⟨2027, 6, 2⟩)) = .offen ∧ b (.bestritten ⟨2027, 6, 1⟩ (some ⟨2027, 6, 10⟩)) = .offen ∧ b (.bestritten ⟨2027, 6, 9⟩ (some ⟨2027, 6, 11⟩)) = .aufEigenesRisiko ∧ b (.bestrittenMitTitel ⟨2027, 6, 10⟩ none) = .sicherstellen ∧ b (.bestrittenMitTitel ⟨2027, 6, 1⟩ (some ⟨2027, 6, 1⟩)) = .sicherstellen ∧ b (.bestrittenMitTitel ⟨2027, 6, 1⟩ (some ⟨2027, 6, 2⟩)) = .offen ∧ b (.bestrittenMitTitel ⟨2027, 6, 9⟩ none) = .offen ∧ b (.nurVomSchuldner true) = .zahlen ∧ b (.nurVomSchuldner false) = .sicherstellen ∧ b .nichtAngemeldet = .aufEigenesRisiko := by
  decide

/-- § 150 Abs 4 Satz 2: Wird der sichergestellte Betrag wieder frei? `fristEnde`: letzter Tag der Frist, die das Gericht dem Gläubiger gesetzt hat, ein freier Tag schon berücksichtigt. `klage`: Tag der Klage oder der Wiederaufnahme des Prozesses. `heute`: Tag, an dem gefragt wird.
    * @key p150/abs4/satz2 -/
def wirdFrei (fristEnde : Datum) (klage : Option Datum) (heute : Datum) : Bool := Datum.lt fristEnde heute && !klage.any (Datum.le · fristEnde)

/-- Wer die Frist versäumt, verliert die Sicherheit. -/
theorem io_plan_freiwerden :
    let f := wirdFrei ⟨2027, 9, 30⟩
    f none ⟨2027, 9, 30⟩ = false ∧ f none ⟨2027, 10, 1⟩ = true ∧ f (some ⟨2027, 9, 30⟩) ⟨2027, 10, 1⟩ = false ∧ f (some ⟨2027, 10, 1⟩) ⟨2027, 10, 2⟩ = true := by
  decide

/-! ## Sonderabsprachen (§ 150a) -/

/-- Was einem Gläubiger versprochen wird. -/
inductive Vorteil where
  /-- Er soll mehr bekommen als die anderen. `wegenDesPlans`: im Hinblick auf den Plan vereinbart. -/
  | mehr (wegenDesPlans : Wertung)
  /-- Entgelt für die Abtretung seiner Forderung. `ueberhoeht`: Es ist höher, als es der wirtschaftlichen Lage des Schuldners unmittelbar vor der Eröffnung entspricht, bei früherer Abtretung der Lage bei der Abtretung. `wegenDesPlans`: wie oben. -/
  | kaufpreis (ueberhoeht wegenDesPlans : Wertung)
  deriving DecidableEq, Repr

/-- § 150a Satz 1 und 3 mit RS0051928 und RS0135519: Ist die Absprache ungültig? Gleich, ob der Schuldner oder jemand anderer sie trifft. `bestaetigt`: Tag, an dem die Bestätigung rechtskräftig wurde. `keinPlanMehr`: Es steht fest, dass kein Plan zustande kommt.
    * @key p150a/t1/satz1
    * @key p150a/t1/satz3 -/
def ungueltig (vereinbart : Datum) (bestaetigt : Option Datum) (keinPlanMehr : Bool) (v : Vorteil) : Wertung :=
  if keinPlanMehr || bestaetigt.any (Datum.le · vereinbart) then .nein
  else match v with
    | .mehr wegenDesPlans => wegenDesPlans
    | .kaufpreis ueberhoeht wegenDesPlans => ueberhoeht.und wegenDesPlans

/-- Das Versprechen, den Rest nach der Zustimmung heimlich nachzuzahlen, gilt nicht. Ein fairer Kauf der Forderung schon. -/
theorem io_plan_absprache :
    let u := ungueltig ⟨2027, 5, 1⟩ (some ⟨2027, 7, 1⟩) false
    u (.mehr .ja) = .ja ∧ u (.mehr .nein) = .nein ∧ u (.mehr .offen) = .offen ∧ u (.kaufpreis .nein .ja) = .nein ∧ u (.kaufpreis .ja .ja) = .ja ∧ u (.kaufpreis .ja .nein) = .nein ∧ u (.kaufpreis .offen .ja) = .offen ∧ ungueltig ⟨2027, 7, 1⟩ (some ⟨2027, 7, 1⟩) false (.mehr .ja) = .nein ∧ ungueltig ⟨2027, 5, 1⟩ none false (.mehr .ja) = .ja ∧ ungueltig ⟨2027, 5, 1⟩ none true (.mehr .ja) = .nein := by
  decide

/-- § 150a Satz 2: Kann das Geleistete an diesem Tag noch zurückgefordert werden?
    * @key p150a/t1/satz2 -/
def zurueckfordern (absprache : Wertung) (geleistet verlangt : Datum) : Ausgang := AustrianLawLean.ZPO.Revisionszulaessigkeit502.folgeWenn (absprache.und ((Fristfunktion.zivilrecht.ende (argKalender .offen) (geleistet.plusJahre 3).toTag).rechtzeitig verlangt.toTag))

/-- Gezahlt am 15. September 2027: Der 15. September 2030 ist ein Sonntag, also geht es noch am Montag, dem 16. Gezahlt am 15. September 2026: Rückforderung bis Samstag, 15. September 2029, und weiter bis Montag, 17. Endet die Frist an einem Werktag, bleibt es dabei. -/
theorem io_plan_rueckforderung :
    let z := zurueckfordern .ja
    z ⟨2027, 9, 15⟩ ⟨2030, 9, 16⟩ = .besteht ∧ z ⟨2027, 9, 15⟩ ⟨2030, 9, 17⟩ = .nichtGeregelt ∧ z ⟨2026, 9, 15⟩ ⟨2029, 9, 17⟩ = .besteht ∧ z ⟨2026, 9, 15⟩ ⟨2029, 9, 18⟩ = .nichtGeregelt ∧ z ⟨2027, 9, 16⟩ ⟨2030, 9, 16⟩ = .besteht ∧ z ⟨2027, 9, 16⟩ ⟨2030, 9, 17⟩ = .nichtGeregelt ∧
    z ⟨2027, 4, 19⟩ ⟨2030, 4, 19⟩ = .besteht ∧ z ⟨2027, 4, 19⟩ ⟨2030, 4, 23⟩ = .offen ∧ zurueckfordern .nein ⟨2027, 9, 15⟩ ⟨2027, 10, 1⟩ = .nichtGeregelt ∧ zurueckfordern .offen ⟨2027, 9, 15⟩ ⟨2027, 10, 1⟩ = .offen := by
  decide +kernel

/-! ## Bürgen und Mitschuldner (§ 151) -/

/-- Wer neben dem Schuldner haftet. -/
inductive Mithaftender where
  /-- Bürge, Mitschuldner oder Rückgriffsverpflichteter. `beschraenktAuf`: Betrag in Cent, auf den seine Haftung mit ausdrücklicher Zustimmung des Gläubigers beschränkt ist; `none` ohne Zustimmung. Er haftet sonst für die ganze Forderung. -/
  | buerge (beschraenktAuf : Option Nat)
  /-- Unbeschränkt haftender Gesellschafter der insolventen Personengesellschaft oder Erbe bei einer Verlassenschaft (§ 164 Abs 2). `eigensVerpflichtet`: Er haftet auch aus einem eigenen Vertrag, etwa als Bürge. `planAnders`: Der Plan nimmt ihn von der Wirkung aus. -/
  | gesellschafter (eigensVerpflichtet planAnders : Bool)
  deriving DecidableEq, Repr

/-- § 151 mit RS0032057 und RS0112372: Wie viel kann der Gläubiger von ihm noch verlangen, in Cent? `gezahlt`: was er vom Schuldner auf Grund des Plans schon hat.
    * @key p151/t1 -/
def vomMithaftendenCent (forderung promille gezahlt : Nat) : Mithaftender → Nat
  | .buerge none => forderung - gezahlt
  | .buerge (some betrag) => min betrag (forderung - gezahlt)
  | .gesellschafter eigensVerpflichtet planAnders => (if eigensVerpflichtet || planAnders then forderung else quoteCent forderung promille) - gezahlt

/-- Kredit 50.000 Euro, Quote 20 %, 10.000 Euro sind bezahlt: Der Bürge schuldet noch 40.000 Euro. Hat die Bank zugestimmt, dass er nur für 15.000 haftet, sind es 15.000. -/
theorem io_plan_buerge :
    let v := vomMithaftendenCent 5000000 200
    v 1000000 (.buerge none) = 4000000 ∧ v 0 (.buerge none) = 5000000 ∧ v 1000000 (.buerge (some 1500000)) = 1500000 ∧ v 4000000 (.buerge (some 1500000)) = 1000000 ∧ v 1000000 (.buerge (some 0)) = 0 ∧ v 400000 (.gesellschafter false false) = 600000 ∧ v 400000 (.gesellschafter true false) = 4600000 ∧ v 400000 (.gesellschafter false true) = 4600000 := by
  decide

end AustrianLawLean.IO.SanierungsplanInhalt
