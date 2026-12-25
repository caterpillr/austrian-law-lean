import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Burgenländisches Leichen- und Bestattungswesengesetz 2019: Grab, Grabrecht und Bestattungsart

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländisches Leichen- und Bestattungswesengesetz 2019, LGBl.Nr. 76/2018, Gesetzesnummer 20001189, Fassung
vom 25. Dezember 2026, CC BY 4.0, alle zitierten Bestimmungen in Kraft seit 1. Jänner 2019: § 11 (`LBG40020394`),
§ 20 (`LBG40020403`), § 27 (`LBG40020410`), § 31 (`LBG40020414`), § 35 (`LBG40020418`), § 37 (`LBG40020420`),
§ 38 (`LBG40020421`).

**§ 27 Abs 1:** „Eine Enterdigung ist erst nach Ablauf einer Mindestruhefrist von zehn Jahren zulässig.“ Abs 2: „Die
Bürgermeisterin oder der Bürgermeister darf die Enterdigung nur bewilligen, wenn keine sanitätspolizeilichen Bedenken
entgegenstehen.“

**§ 31 Abs 2:** „Die Freigabe eines Grundstückes zu anderweitiger Verwendung darf hierbei frühestens 30 Jahre nach der
letzten Bestattung erfolgen.“

**§ 35 Abs 2:** „Das Benützungsrecht wird einer Person auf eine bestimmte Dauer verliehen und kann jeweils auf zehn Jahre oder
ein Vielfaches von zehn Jahren erneuert werden.“

§§ 35 bis 38 stehen im 6. Abschnitt „Benützung von Grabstellen der Gemeinden“: Die Regeln zum Benützungsrecht gelten nur für
Friedhöfe, die die Gemeinde errichtet hat oder erhält (§ 35 Abs 1), nicht für kirchliche oder andere.

**§ 37 Abs 2:** „Die gemäß Abs. 1 Z 1 erlöschenden Benützungsrechte sind jeweils mindestens sechs Monate vor Ablauf des
Benützungsrechtes schriftlich der oder dem bisherigen Benützungsberechtigten zwecks allfälliger Erneuerung des
Benützungsrechtes anzuzeigen. Erfolgt binnen drei Monaten ab erfolgter Anzeige keine Erneuerung des Benützungsrechtes, hat
die Gemeinde durch Anschlag an der Amtstafel die Verfügbarkeit der frei gewordenen Grabstelle öffentlich kundzumachen.“

## Geltungsbeginn

§ 44 Abs 1: in Kraft seit 1. Jänner 2019 (`LBG40020427`). Nach § 43 Abs 2 gelten die damals bestehenden Benützungsrechte als
Benützungsrechte dieses Gesetzes. Jede Funktion nimmt den Tag der Handlung (`stichtag`) und sagt für Tage vor dem 1. Jänner
2019 nichts (`none`); das Burgenländische Gesetz von 1970 (LGBl. Nr. 16/1970) ist nicht modelliert. Der Tag der Beisetzung
darf früher liegen.

## Rechnung (Lesarten)

* Fristen, nach deren Ablauf eine Handlung der bisher berechtigten Person zu spät ist oder etwas verfällt (`nachFristende`): Ob das
  Ende nach § 33 Abs 2 AVG auf den nächsten Werktag rückt, sagt das Gesetz nicht; dazwischen ist das Ergebnis `offen`.
* „Erst nach Ablauf“ von zehn Jahren: Die Frist endet mit dem Ablauf des zehnten Jahrestages der Beisetzung; die Enterdigung ist
  erst am Tag danach zulässig. „Frühestens 30 Jahre nach“ der letzten Bestattung schließt den dreißigsten Jahrestag ein.
  Beide Lesarten rücken das Ende nicht auf einen Werktag (bloßer Zeitablauf).
* Die Mindestruhefrist des § 27 Abs 1 Satz 2 steht nach Satz 1, der die behördlich angeordneten Enterdigungen ausnimmt. Ob
  sie auch für diese gilt, ist offen gelassen (`behoerdlich`).
* „Mindestens sechs Monate vor Ablauf“ wird von beiden Enden gezählt (`mindestensMonateVor`): Stimmen die Rechnungen an
  Monatsenden nicht überein, ist das Ergebnis `offen`. Ob das zurückgerechnete Ende nach § 33 Abs 2 AVG auf den nächsten Werktag
  rückt, sagt das Gesetz nicht: Zwischen beiden Enden ist das Ergebnis ebenfalls `offen`.
* „Binnen drei Monaten“ (§ 37 Abs 2): § 35 Abs 1 nennt das AVG nur für das Verfahren zur Verleihung des Benützungsrechts. Ob
  das Ende für die Erneuerung nach § 33 Abs 2 AVG auf den nächsten Werktag rückt, sagt das Gesetz nicht: Zwischen dem
  rechnerischen und dem verschobenen Ende ist das Ergebnis `offen`.
* § 38 Abs 2 sagt wörtlich „sofern nicht eine nachweisliche Übergabe an eine oder einen neuen Benützungsberechtigten erfolgt
  oder es sich nicht um erhaltungswürdige Grabstellen handelt“. Zwei Lesarten: (a) Die Gemeinde darf nur entfernen, wenn weder
  übergeben wurde noch die Grabstelle erhaltungswürdig ist. (b) Beim Wort genommen beschränkt die zweite Verneinung das
  Entfernen auf erhaltungswürdige Grabstellen. Für (a) spricht Abs 3, der erhaltungswürdige Grabstellen einer eigenen
  Übertragung vorbehält. Ohne Übergabe ist bei erhaltungswürdigen Grabstellen nach Fristablauf das Ergebnis `offen`; bei
  anderen folgt das Modell (a).
* § 11 Abs 3 nennt „die Eltern und Geschwister“ in einem Glied; das Modell stellt die Eltern vor die Geschwister (Lesart nach
  „in der Reihenfolge später Genannte“).

## Rechtsprechung

* **LVwG Burgenland, 2. 7. 2026, E 202/15/2026.001/008** (ECLI:AT:LVWGBU:2026:E.202.15.2026.001.008): § 41 iVm § 33 Abs 5 Z 4.
  Adressat ist nur, wer die gewerblichen Arbeiten durchführt; wer sie bloß beauftragt, begeht diese Übertretung nicht. Das
  Verfahren wurde eingestellt, die Revision für unzulässig erklärt. § 33 ist nicht modelliert.

Sonst zu den modellierten Bestimmungen keine Entscheidung gefunden: Abfragen am 25. 12. 2026 bei Vwgh, Lvwg, Vfgh und Justiz nach dem Gesetzesnamen sowie nach
‚Enterdigung‘ (Vwgh mit Entscheidungstexten, Lvwg, Justiz) und ‚Benützungsrecht AND Grabstelle‘; in den gesichteten Treffern keine Entscheidung zu
diesem Gesetz; die Justiz-Entscheidungstexte sind nicht vollständig gelesen.

## Nicht modelliert

* § 29: Die Bezirksverwaltungsbehörde kann für die staatliche Kriegsgräberfürsorge Ausnahmen von den §§ 24 bis 27 zulassen,
  also auch von der Mindestruhefrist. `enterdigung` gilt nur außerhalb solcher Ausnahmen.
* §§ 1 bis 10 (Totenbeschau), §§ 12 bis 19 (Obduktion, Aufbahrung, Bestattungspflicht; die Frist in `BgldLBG/Fristen.lean`).
* § 20 Abs 3 bis 5 (Anatomie, Sammelbestattung), §§ 21 bis 26 (Beisetzung, Urne, Überführung, Versargung).
* § 28, § 30, § 31 Abs 1 und 3 bis 5, §§ 32 bis 34 (Bestattungsanlagen, Enteignung, Friedhofsordnung, Aufbahrungshalle).
* § 36 (Übertragung), § 38 Abs 3 (erhaltungswürdige Grabstellen), §§ 39, 40 (Entgelte), § 43 Abs 1, 3 und 4.
-/

-- Modultabelle: §§ 20 Abs 2, 27, 31 Abs 2, 35, 37, 38 BgldLBG (Burgenland) | `ruhefrist_grenze`, `freigabe_grenze`, `bedenken_schliessen_aus`

namespace AustrianLawLean.BgldLBG.Grab

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Inkrafttreten (§ 44 Abs 1). -/
def inKraft : Datum := ⟨2019, 1, 1⟩

/-- Ergebnis von `f` nur für Handlungstage ab dem Inkrafttreten. -/
def abInKraft {α : Type} (stichtag : Datum) (f : α) : Option α :=
  if Datum.le inKraft stichtag then some f else none

/-- Liegt `d` im Zählbereich von `Datum.toTag` (ab dem 1. Jänner 2000)? -/
def zaehlbar (d : Datum) : Bool := decide (2000 ≤ d.jahr)

/-- **Rückwärtsfrist ‚mindestens `n` Monate vor `ende`‘** (Lesart, siehe Kopf): `ja`, wenn `tag` sowohl von `tag` vorwärts als auch
von `ende` rückwärts gezählt früh genug liegt. `nein`, wenn nach beiden Zählungen zu spät und auch dann, wenn das zurückgerechnete
Ende auf den nächsten Werktag rückte. Sonst `offen`. -/
def mindestensMonateVor (n : Nat) (tag ende : Datum) : Wertung :=
  let vor := Datum.le (tag.plusMonate n) ende
  let grenze := DatumZurueck.monateZurueck ende n
  let rueck := Datum.le tag grenze
  if vor && rueck then .ja
  else if !vor && !rueck && zaehlbar grenze &&
      decide ((Regel.avg33.ende (argKalender .offen) grenze.toTag).spaet < tag.toTag) then .nein
  else .offen

/-- Wie ein Antrag auf Enterdigung steht. -/
inductive Enterdigung where
  /-- Behördlich angeordnet: keine Bewilligung; ob die Ruhefrist gilt, ist offen. -/
  | behoerdlich
  /-- Die Mindestruhefrist von zehn Jahren ist nicht abgelaufen. -/
  | ruhefrist
  /-- Nahe Angehörige ohne glaubhafte hinreichende Gründe (§ 27 Abs 2 Satz 1). -/
  | keinAntragsgrund
  /-- Sanitätspolizeiliche Bedenken (§ 27 Abs 2 Satz 2). -/
  | bedenken
  /-- Die Voraussetzungen liegen vor; die Bewilligung steht im Ermessen („darf … nur“). -/
  | bewilligungMoeglich
  /-- Eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 27 Abs 1 Satz 2: Der Tag `stichtag` liegt nach dem Ablauf von zehn Jahren ab der Beisetzung (Lesart). -/
def ruhefristAbgelaufen (beisetzung stichtag : Datum) : Bool :=
  Datum.lt (beisetzung.plusJahre 10) stichtag

/-- § 27 Abs 1 und 2 für den Antrag naher Angehöriger (ohne Ausnahme nach § 29, Kriegsgräberfürsorge). `gruende`: hinreichende Gründe glaubhaft gemacht; `bedenken`:
sanitätspolizeiliche Bedenken. Feststehende Ausschlüsse gehen offenen Wertungen vor. -/
def enterdigung (stichtag beisetzung : Datum) (behoerdlich : Bool) (gruende bedenken : Wertung) : Option Enterdigung :=
  abInKraft stichtag <|
    if behoerdlich then .behoerdlich
    else if !ruhefristAbgelaufen beisetzung stichtag then .ruhefrist
    else if gruende = .nein then .keinAntragsgrund
    else if bedenken = .ja then .bedenken
    else if gruende = .offen || bedenken = .offen then .offen
    else .bewilligungMoeglich

/-- § 31 Abs 2 Satz 3: Sind am Tag `stichtag` die 30 Jahre seit der letzten Bestattung um? Nur diese Mindestfrist, nicht die
übrigen Voraussetzungen der Auflassung. -/
def freigabeFristGewahrt (stichtag letzteBestattung : Datum) : Option Bool :=
  abInKraft stichtag (Datum.le (letzteBestattung.plusJahre 30) stichtag)

/-- § 35 Abs 2: Dauer in Jahren einer **Erneuerung** („zehn Jahre oder ein Vielfaches“). -/
def erneuerungsdauer (stichtag : Datum) (jahre : Nat) : Option Bool :=
  abInKraft stichtag (decide (0 < jahre) && decide (jahre % 10 = 0))

/-- § 37 Abs 2 Satz 1: Wurde das Erlöschen rechtzeitig (mindestens sechs Monate vorher) angezeigt? -/
def anzeigeRechtzeitig (stichtag anzeige ablauf : Datum) : Option Wertung :=
  abInKraft stichtag (mindestensMonateVor 6 anzeige ablauf)

/-- § 37 Abs 2 Satz 2: Wahrt eine Erneuerung am Tag `erneuerung` die drei Monate ab der Anzeige? Sonst hat die Gemeinde die
Verfügbarkeit kundzumachen. -/
def erneuerungBinnenFrist (stichtag anzeige erneuerung : Datum) : Option Wertung :=
  abInKraft stichtag
    (if zaehlbar anzeige && zaehlbar erneuerung then
      Fristende.rechtzeitigMitOderOhneVerschiebung (anzeige.plusMonate 3) erneuerung
     else .offen)

/-- Ist die Frist, die rechnerisch am Tag `ende` endet, am Tag `tag` abgelaufen? `offen`, solange offen ist, ob das Ende nach
§ 33 Abs 2 AVG auf den nächsten Werktag rückt (an diesen Fristen hängt eine Handlung der berechtigten Person). -/
def nachFristende (ende tag : Datum) : Wertung :=
  Wertung.nicht (Fristende.rechtzeitigMitOderOhneVerschiebung ende tag)

/-- § 38 Abs 1: Lässt die bisher berechtigte Person die Leichenreste und Urnen nicht binnen sechs Monaten nach dem Erlöschen
anderweitig beisetzen, dürfen sie in ein Gemeinschaftsgrab. Am letzten Tag der sechs Monate noch nicht. -/
def gemeinschaftsgrabZulaessig (stichtag erloschen : Datum) (andersBeigesetzt : Bool) : Option Wertung :=
  abInKraft stichtag (Wertung.und (Wertung.ofBool (!andersBeigesetzt)) (nachFristende (erloschen.plusMonate 6) stichtag))

/-- § 38 Abs 2 Satz 2: Darf die Gemeinde Denkmäler und andere Gegenstände entfernen? Nach den sechs Monaten, wenn sie nicht
nachweislich an eine neue berechtigte Person übergeben sind. Ist die Grabstelle erhaltungswürdig, ist das Ergebnis `offen`
(zwei Lesarten, siehe Kopf). -/
def gemeindeDarfEntfernen (stichtag erloschen : Datum) (uebergeben erhaltungswuerdig : Bool) : Option Wertung :=
  abInKraft stichtag (Wertung.und (if uebergeben then .nein else if erhaltungswuerdig then .offen else .ja)
    (nachFristende (erloschen.plusMonate 6) stichtag))

/-- § 38 Abs 2 letzter Satz: Gelagerte Gegenstände verfallen nach sechs Monaten Lagerung, wenn die bisher berechtigte Person sie
trotz schriftlicher Aufforderung nicht an sich genommen hat. -/
def verfallen (stichtag lagerbeginn : Datum) (aufgefordert abgeholt : Bool) : Option Wertung :=
  abInKraft stichtag (Wertung.und (Wertung.ofBool (aufgefordert && !abgeholt))
    (nachFristende (lagerbeginn.plusMonate 6) stichtag))

/-- § 38 Abs 4: Urnen, die länger als zwölf Monate beim Bestattungsunternehmen liegen oder niemandem zugeordnet werden
können, dürfen in ein Sammelgrab. **Annahme:** Es ist keine Beisetzung erfolgt („ohne dass eine Beisetzung erfolgt ist“);
die Funktion fragt das nicht ab. -/
def sammelgrabZulaessig (stichtag uebernahme : Datum) (zuordenbar : Bool) : Option Bool :=
  abInKraft stichtag (!zuordenbar || Datum.lt (uebernahme.plusJahre 1) stichtag)

/-- Die Bestattungsart (§ 20 Abs 1). -/
inductive Art where
  | erde
  | feuer
  deriving DecidableEq, Repr

/-- Wer die Bestattungsart bestimmt (§ 20 Abs 2). -/
inductive Bestimmt where
  /-- Die Art steht durch den Willen der oder des Verstorbenen oder die Einigung der Angehörigen fest. -/
  | art (a : Art)
  /-- Die nach § 19 Abs 5 zuständige Gemeinde führt die Leiche der Erd- oder der Feuerbestattung zu. -/
  | gemeinde
  /-- Die Angehörigen sind da, haben sich aber noch nicht erklärt. -/
  | angehoerigeEntscheiden
  deriving DecidableEq, Repr

/-- § 20 Abs 2. `wille`: ermittelter Wille der oder des Verstorbenen; `angehoerige`: nahe Angehörige vorhanden; `einigung`:
ihre gemeinsame Entscheidung; `uneinig`: sie können sich nicht einigen. -/
def bestattungsart (stichtag : Datum) (wille : Option Art) (angehoerige uneinig : Bool) (einigung : Option Art) :
    Option Bestimmt :=
  abInKraft stichtag <|
    match wille with
    | some a => .art a
    | none =>
      if !angehoerige || uneinig then .gemeinde
      else match einigung with
        | some a => .art a
        | none => .angehoerigeEntscheiden

/-- Die nahen Angehörigen des § 11 Abs 3 in der Reihenfolge des Gesetzes. -/
inductive Angehoeriger where
  | ehegatte
  | partner
  | lebensgefaehrte
  | kind
  | elternteil
  | geschwister
  deriving DecidableEq, Repr

/-- Ein vorhandener Angehöriger mit den Eigenschaften, an denen § 11 Abs 3 das Nachrücken knüpft. Die Volljährigkeit zählt nach
dem Wortlaut nur bei den Kindern. -/
structure Person where
  klasse : Angehoeriger
  volljaehrig : Bool
  geschaeftsunfaehig : Bool
  verzichtet : Bool

/-- § 11 Abs 3: Kommt die Person in Betracht (nicht geschäftsunfähig, kein Verzicht, als Kind volljährig)? -/
def inBetracht (p : Person) : Bool :=
  !p.geschaeftsunfaehig && !p.verzichtet && (p.klasse != .kind || p.volljaehrig)

/-- Die Klassen in der Reihenfolge des Gesetzes. -/
def reihenfolge : List Angehoeriger :=
  [.ehegatte, .partner, .lebensgefaehrte, .kind, .elternteil, .geschwister]

/-- § 11 Abs 3: die erste Klasse, aus der jemand in Betracht kommt (`none`: niemand). -/
def berufen (vorhanden : List Person) : Option Angehoeriger :=
  reihenfolge.find? fun k => vorhanden.any fun p => p.klasse == k && inBetracht p

/-! ## Sätze -/

/-- Die Grenze der Mindestruhefrist: Beisetzung am 3. Mai 2020, am 3. Mai 2030 noch nicht, am 4. Mai 2030 abgelaufen. -/
theorem ruhefrist_grenze :
    ruhefristAbgelaufen ⟨2020, 5, 3⟩ ⟨2030, 5, 3⟩ = false ∧ ruhefristAbgelaufen ⟨2020, 5, 3⟩ ⟨2030, 5, 4⟩ = true := by
  decide

/-- Vor dem Ablauf der Ruhefrist ist jede nicht behördliche Enterdigung ausgeschlossen, auch bei offenen Wertungen (im Modell
ohne die Ausnahmen des § 29). -/
theorem ruhefrist_schliesst_aus (stichtag beisetzung : Datum) (g b : Wertung) (h : Datum.le inKraft stichtag = true)
    (hr : ruhefristAbgelaufen beisetzung stichtag = false) :
    enterdigung stichtag beisetzung false g b = some .ruhefrist := by
  simp [enterdigung, abInKraft, h, hr]

/-- Anwendung: Beisetzung 2024, Antrag 2026, alle Wertungen offen. -/
example : enterdigung ⟨2026, 3, 2⟩ ⟨2024, 1, 10⟩ false .offen .offen = some .ruhefrist :=
  ruhefrist_schliesst_aus _ _ _ _ (by decide) (by decide)

/-- Sanitätspolizeiliche Bedenken schließen die Bewilligung aus, auch wenn die Gründe noch offen sind. -/
theorem bedenken_schliessen_aus :
    enterdigung ⟨2040, 1, 2⟩ ⟨2020, 5, 3⟩ false .offen .ja = some .bedenken ∧
    enterdigung ⟨2040, 1, 2⟩ ⟨2020, 5, 3⟩ false .nein .nein = some .keinAntragsgrund ∧
    enterdigung ⟨2040, 1, 2⟩ ⟨2020, 5, 3⟩ false .ja .offen = some .offen ∧
    enterdigung ⟨2040, 1, 2⟩ ⟨2020, 5, 3⟩ false .ja .nein = some .bewilligungMoeglich ∧
    enterdigung ⟨2021, 1, 2⟩ ⟨2020, 5, 3⟩ true .nein .ja = some .behoerdlich ∧
    enterdigung ⟨2018, 12, 31⟩ ⟨2001, 5, 3⟩ false .ja .nein = none := by decide

/-- Die Freigabe: am dreißigsten Jahrestag der letzten Bestattung zulässig, am Tag davor nicht. -/
theorem freigabe_grenze :
    freigabeFristGewahrt ⟨2050, 6, 30⟩ ⟨2020, 6, 30⟩ = some true ∧
    freigabeFristGewahrt ⟨2050, 6, 29⟩ ⟨2020, 6, 30⟩ = some false ∧
    freigabeFristGewahrt ⟨2018, 6, 30⟩ ⟨1980, 6, 30⟩ = none := by decide

/-- Eine Erneuerung auf 10 oder 20 Jahre ist möglich, auf 0, 5 oder 25 Jahre nicht. -/
theorem erneuerung_vielfache :
    erneuerungsdauer ⟨2026, 1, 1⟩ 10 = some true ∧ erneuerungsdauer ⟨2026, 1, 1⟩ 20 = some true ∧
    erneuerungsdauer ⟨2026, 1, 1⟩ 0 = some false ∧ erneuerungsdauer ⟨2026, 1, 1⟩ 5 = some false ∧
    erneuerungsdauer ⟨2026, 1, 1⟩ 25 = some false ∧ erneuerungsdauer ⟨2018, 12, 31⟩ 10 = none := by decide

/-- Sechs Monate vorher: Ablauf am 31. Dezember 2026, Anzeige am 30. Juni rechtzeitig, am 1. Juli nicht. An Monatsenden
bleibt es offen: Ablauf am 28. Februar 2027, Anzeige am 31. August 2026. -/
theorem anzeige_grenze_bgld :
    anzeigeRechtzeitig ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ ⟨2026, 12, 31⟩ = some .ja ∧
    anzeigeRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 7, 1⟩ ⟨2026, 12, 31⟩ = some .nein ∧
    anzeigeRechtzeitig ⟨2026, 8, 31⟩ ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩ = some .offen := by decide

/-- Drei Monate ab der Anzeige: Anzeige am 27. September 2026, das rechnerische Ende ist Sonntag, der 27. Dezember 2026. Bis
dahin ist die Erneuerung rechtzeitig, am Montag, dem 28., offen, am 29. nicht mehr. -/
theorem erneuerung_grenze :
    erneuerungBinnenFrist ⟨2026, 12, 27⟩ ⟨2026, 9, 27⟩ ⟨2026, 12, 27⟩ = some .ja ∧
    erneuerungBinnenFrist ⟨2026, 12, 28⟩ ⟨2026, 9, 27⟩ ⟨2026, 12, 28⟩ = some .offen ∧
    erneuerungBinnenFrist ⟨2026, 12, 29⟩ ⟨2026, 9, 27⟩ ⟨2026, 12, 29⟩ = some .nein := by decide +kernel

/-- Sechs Monate nach dem Erlöschen (§ 38), sechs Monate Lagerung mit Aufforderung ohne Abholung, zwölf Monate für Urnen: am letzten Tag noch
nicht, am Tag danach schon. -/
theorem raeumung_grenzen_bgld :
    gemeinschaftsgrabZulaessig ⟨2027, 6, 30⟩ ⟨2026, 12, 30⟩ false = some .nein ∧
    gemeinschaftsgrabZulaessig ⟨2027, 7, 1⟩ ⟨2026, 12, 30⟩ false = some .ja ∧
    gemeinschaftsgrabZulaessig ⟨2027, 7, 1⟩ ⟨2026, 12, 30⟩ true = some .nein ∧
    gemeindeDarfEntfernen ⟨2027, 7, 1⟩ ⟨2026, 12, 30⟩ false false = some .ja ∧
    gemeindeDarfEntfernen ⟨2027, 6, 30⟩ ⟨2026, 12, 30⟩ false false = some .nein ∧
    gemeindeDarfEntfernen ⟨2027, 7, 1⟩ ⟨2026, 12, 30⟩ true false = some .nein ∧
    gemeindeDarfEntfernen ⟨2027, 7, 1⟩ ⟨2026, 12, 30⟩ false true = some .offen ∧
    gemeindeDarfEntfernen ⟨2027, 6, 30⟩ ⟨2026, 12, 30⟩ false true = some .nein ∧
    verfallen ⟨2027, 7, 1⟩ ⟨2026, 12, 30⟩ true false = some .ja ∧
    verfallen ⟨2027, 7, 1⟩ ⟨2026, 12, 30⟩ false false = some .nein ∧
    verfallen ⟨2027, 7, 1⟩ ⟨2026, 12, 30⟩ true true = some .nein ∧
    verfallen ⟨2027, 6, 30⟩ ⟨2026, 12, 30⟩ true false = some .nein ∧
    sammelgrabZulaessig ⟨2027, 3, 1⟩ ⟨2026, 3, 1⟩ true = some false ∧
    sammelgrabZulaessig ⟨2027, 3, 2⟩ ⟨2026, 3, 1⟩ true = some true ∧
    sammelgrabZulaessig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ false = some true := by decide

/-- Der Wille der oder des Verstorbenen geht allem vor, auch der Uneinigkeit der Angehörigen. -/
theorem wille_geht_vor (stichtag : Datum) (a : Art) (x u : Bool) (e : Option Art) (h : Datum.le inKraft stichtag = true) :
    bestattungsart stichtag (some a) x u e = some (.art a) := by
  simp [bestattungsart, abInKraft, h]

/-- Anwendung des Satzes: Erdbestattung gewollt, Angehörige uneinig und für die Feuerbestattung. -/
example : bestattungsart ⟨2026, 1, 1⟩ (some .erde) true true (some .feuer) = some (.art .erde) :=
  wille_geht_vor _ _ _ _ _ (by decide)

/-- Ohne Willen: Angehörige, ihre Einigung, sonst die Gemeinde. -/
theorem ohne_willen :
    bestattungsart ⟨2026, 1, 1⟩ none true false (some .feuer) = some (.art .feuer) ∧
    bestattungsart ⟨2026, 1, 1⟩ none true false none = some .angehoerigeEntscheiden ∧
    bestattungsart ⟨2026, 1, 1⟩ none true true (some .feuer) = some .gemeinde ∧
    bestattungsart ⟨2026, 1, 1⟩ none false false none = some .gemeinde ∧
    bestattungsart ⟨2018, 1, 1⟩ (some .erde) true false none = none := by decide

/-- Ein minderjähriges Kind geht den Eltern nicht vor, ein volljähriges schon; wer verzichtet, rückt nicht vor. -/
theorem rangfolge :
    berufen [⟨.kind, false, false, false⟩, ⟨.elternteil, true, false, false⟩] = some .elternteil ∧
    berufen [⟨.kind, true, false, false⟩, ⟨.elternteil, true, false, false⟩] = some .kind ∧
    berufen [⟨.ehegatte, true, false, true⟩, ⟨.geschwister, true, false, false⟩] = some .geschwister ∧
    berufen [⟨.ehegatte, true, true, false⟩] = none ∧
    berufen [⟨.lebensgefaehrte, true, false, false⟩, ⟨.partner, true, false, false⟩] = some .partner := by decide

/-- Ein Datum vor dem Jahr 2000 liegt außerhalb der Zählung: offen. -/
example : erneuerungBinnenFrist ⟨2026, 3, 1⟩ ⟨1999, 12, 1⟩ ⟨2026, 3, 1⟩ = some .offen := by decide +kernel

end AustrianLawLean.BgldLBG.Grab
