import AustrianLawLean.MarkSchG.Schutz
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Marke: Schutzdauer, Erneuerung und Gebühren (§§ 19, 19a, 77d MSchG 1970; §§ 22, 24, 28 PAG)

Fassung: RIS, MSchG (Gesetzesnummer `10002180`): § 19 (`NOR40194825`), § 19a (`NOR40194829`), § 77d (`NOR40194875`).

Dazu aus dem Patentamtsgebührengesetz (PAG, Gesetzesnummer 20003819): § 22 (`NOR40252875`), § 24 (`NOR40194913`) und § 28
(`NOR40209614`).

`Schutz.lean` rechnet die Schutzdauer in Monaten; hier steht sie nach Kalendertagen, und `schutzende_in_monaten` zeigt, dass beide
denselben Monat treffen.

Zitate:
* **§ 19 MSchG:** „Das Markenrecht entsteht mit dem Tag der Eintragung in das Markenregister (Registrierung). Die Schutzdauer beträgt
  zehn Jahre ab dem Tag der Anmeldung. Sie kann durch rechtzeitige Zahlung einer Erneuerungsgebühr immer wieder um zehn Jahre
  verlängert werden. Die neue Schutzdauer ist ohne Rücksicht auf den Tag der Erneuerung vom Ende der unmittelbar vorangegangenen
  Schutzdauer an zu berechnen.“
* **§ 19a MSchG:** „Das Patentamt informiert den Markeninhaber spätestens sechs Monate im Voraus über das Ende der Schutzdauer. Dieses
  Informationsschreiben bedarf weder einer Unterschrift noch einer Beglaubigung der Behörde.“ „Die Information gemäß Abs. 1 oder ihr
  Unterbleiben ist für die Schutzdauer oder Erneuerung ohne Belang und begründet keine Ansprüche.“
* **§ 24 PAG:** „Die Erneuerungsgebühr beträgt 1. für eine Marke 700 Euro, 2. für eine Verbandsmarke 1 300 Euro, 3. für eine
  Gewährleistungsmarke 1 300 Euro.“ „Die Erneuerungsgebühr kann frühestens ein Jahr vor dem Ende der Schutzdauer und spätestens sechs
  Monate nach deren Ende eingezahlt werden. Bei jeder Zahlung nach dem Ende der Schutzdauer ist außer der Erneuerungsgebühr ein
  Zuschlag von 20 vH dieser Gebühr zu zahlen.“
* **§ 22 PAG:** Abs 1 (sinngemäß, der Text ist als Liste gesetzt): Anmeldegebühr 270 Euro für eine Marke, 450 Euro für eine Verbands-
  oder Gewährleistungsmarke, 75 Euro je Klasse ab der vierten.
  „Bei elektronischer
  Anmeldung reduziert sich die Anmeldegebühr (Abs. 1 Z 1) um 20 Euro.“ „Wenn die Anmeldung nicht zur Registrierung führt, ist folgender
  Betrag zurückzuzahlen: 1. für eine Marke 70 Euro, 2. für eine Verbands- oder Gewährleistungsmarke 100 Euro.“ „Wird die Anmeldung vor
  Zustellung einer nicht die Einzahlung von Gebühren betreffenden schriftlichen Aufforderung zur Mängelbehebung zurückgezogen, ist das
  Eineinhalbfache des unter Abs. 3 genannten Betrages zurückzuzahlen.“ „Die Teilungsgebühr beträgt 200 Euro.“
* **§ 28 Abs 1 Z 4 und 6 PAG (Auszug):** „den Antrag auf Änderung des Anmelders oder Rechtsinhabers, auf Eintragung oder Löschung einer
  Lizenz oder Lizenzübertragung, eines Pfandrechtes oder eines sonstigen, insbesondere dinglichen Rechtes 85 Euro,“ „den Antrag auf
  Eintragung einer Streitanmerkung 40 Euro,“
* **§ 77d MSchG:** „Auf vor dem Inkrafttreten des § 19 in der Fassung des BGBl. I Nr. 124/2017 registrierte Marken ist § 19 in der davor
  geltenden Fassung für die Berechnung der nächstfolgenden Fälligkeit der Erneuerungsgebühr vorbehaltlich des Abs. 2 weiter
  anzuwenden.“ „Die Höhe der gemäß Abs. 1 zu entrichtenden Erneuerungsgebühr reduziert sich um den im Folgenden angegebenen
  Prozentsatz, wenn die darauf folgende Zeitdauer bis zur nächsten Fälligkeit gemäß § 19 in der Fassung des BGBl. I Nr. 124/2017
  weniger als folgendes Ausmaß beträgt: 1. bei weniger als 9 Jahren reduziert sich die Erneuerungsgebühr um 10 vH,“ … „9. bei weniger
  als 1 Jahr reduziert sich die Erneuerungsgebühr um 90 vH.“

Ergänzend gelesen, § 19 in der Fassung vor dem 1. September 2018 (`NOR40059552`): „Das Markenrecht entsteht mit dem Tag der Eintragung
in das Markenregister (Registrierung). Die Schutzdauer endet zehn Jahre nach dem Ende des Monates, in dem die Marke registriert worden
ist. Sie kann durch rechtzeitige Zahlung einer Erneuerungsgebühr immer wieder um zehn Jahre verlängert werden. Die neue Schutzdauer ist
ohne Rücksicht auf den Tag der Erneuerung vom Ende der unmittelbar vorangegangenen Schutzdauer an zu berechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung und Beträge

§ 19 gilt seit dem 1. September 2018, § 19a seit dem 1. März 2018, § 24 PAG seit dem 1. September 2018, § 22 PAG seit dem 1. Juni
2023. Die Beträge sind die des Gesetzes. Nach § 31 Abs 3 PAG kann der Präsident des Patentamts die festen Gebühren jährlich durch
Verordnung im Patentblatt anheben; eine solche Verordnung steht nicht im RIS. Die Gebührenseite des Patentamts
(patentamt.at, abgerufen am 31. Dezember 2026) nennt für Anmeldung (mit 44 Euro Schriftengebühren) und Erneuerung dieselben Beträge.
Das RIS zeigt zum 1. Jänner 2027 unveränderte Fassungen; ein Ministerialentwurf (83/ME XXVIII. GP) schlägt höhere Gebühren und das
Ende dieser Verordnungsermächtigung vor. Ob und wann er Gesetz wird, ist hier offen.

## Annahmen

* Die Schutzdauer endet mit Ablauf des Tages, der dem Anmeldetag nach Tag und Monat entspricht, fehlt er, mit dem Monatsletzten
  (§ 902 Abs 2 ABGB). Ob ein Ende an einem Samstag, Sonntag oder Feiertag verschoben wird, ist offen (`Fristfunktion`).
* Die erste neue Fälligkeit einer vor dem 1. September 2018 registrierten Marke (§ 77d) ist der erste Zehnjahrestag nach dem letzten
  Tag des Registrierungsmonats, der nicht vor dem 1. September 2018 liegt. So beschreibt es die Seite des Patentamts; den alten Wortlaut
  des § 19 nennt die Zitatliste.
* Fristenden zwischen dem 16. März und dem 31. Oktober 2020 ergeben nach dem Ende offen statt nein.

## Befunde

* **Zahlung im Schlussmonat kostet nur mit Zuschlag nach dem Ende (`zuschlag_erst_nach_dem_ende`):** Wer bis zum letzten Tag zahlt,
  zahlt 700 Euro, am Tag danach 840 Euro, und nach sechs Monaten gar nicht mehr.

## Nicht modelliert

* @nicht-modelliert 10002180/p19/abs2: Eintragung eines Hinweises über die Verlängerung, ohne eigene Folge
* @nicht-modelliert 10002180/p19a/abs1/satz2: Form des Informationsschreibens
* @nicht-modelliert 10002180/p19a/abs2: die Funktionen zu Schutzdauer und Erneuerung haben die Information nicht als Eingabe, genau das
  ordnet Abs 2 an
* @nicht-modelliert 20003819/p28/abs1/z1: Antrag auf mündliche Verhandlung in Verfahren vor der Rechts- und Nichtigkeitsabteilung, die
  dieses Paket nicht modelliert
* @nicht-modelliert 20003819/p28/abs3: Jahresgebühren nach Wiedereinsetzung; Marken haben keine Jahresgebühren
* @nicht-modelliert 20003819/p28/abs4: Nachzahlung nach rechtskräftiger Wiederaufnahme eines Verfahrens; Wiederaufnahme modelliert dieses
  Paket nicht

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 19a, 77d MSchG 1970, §§ 22, 24, 28 PAG | `schutzende_in_monaten`, `zuschlag_erst_nach_dem_ende`, `verlaengerung_schliesst_tagesgenau_an`, `ruecktritt_vor_maengelauftrag_bringt_mehr`

namespace AustrianLawLean.MarkSchG.Schutzdauer

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion Ende Fristkalender argKalender)

/-- Seit diesem Tag gelten § 19 (`NOR40194825`) und § 24 PAG (`NOR40194913`). -/
def neueSchutzdauerAb : Datum := ⟨2018, 9, 1⟩

/-- § 19 Abs 1 Satz 2 bis 4: das Ende der Schutzdauer nach `n` Verlängerungen: zehn Jahre ab dem Anmeldetag, jede Verlängerung zehn
    weitere Jahre vom Ende der vorangegangenen Schutzdauer. Der Tag der Zahlung kommt nicht vor.
    @key 10002180/p19/abs1/satz2
    @key 10002180/p19/abs1/satz3
    @key 10002180/p19/abs1/satz4 -/
def schutzendeDatum (anmeldetag : Datum) (n : Nat) : Datum := anmeldetag.plusJahre (10 * (n + 1))

/-- Monate seit dem Jahr 0 (Januar = 0). -/
def monatsIndex (d : Datum) : Nat := 12 * d.jahr + (d.monat - 1)

/-- Die Monatsrechnung in `Schutz.schutzende` trifft denselben Monat wie die Rechnung nach Tagen. -/
theorem schutzende_in_monaten (a : Datum) (n : Nat) (h1 : 1 ≤ a.monat) (h2 : a.monat ≤ 12) :
    monatsIndex (schutzendeDatum a n) = Schutz.schutzende (monatsIndex a) n := by
  unfold schutzendeDatum monatsIndex Schutz.schutzende Datum.plusJahre Datum.plusMonate
  dsimp only
  omega

/-- Jede Verlängerung schiebt das Jahr um genau zehn weiter und lässt Monat und Tag wie beim ersten Ende. -/
theorem verlaengerung_schliesst_tagesgenau_an (a : Datum) (n : Nat) (h1 : 1 ≤ a.monat) (h2 : a.monat ≤ 12) :
    (schutzendeDatum a (n + 1)).jahr = (schutzendeDatum a n).jahr + 10 ∧ (schutzendeDatum a (n + 1)).monat = a.monat := by
  unfold schutzendeDatum Datum.plusJahre Datum.plusMonate
  dsimp only
  omega

/-- § 19a Abs 1 Satz 1: spätester Tag, an dem das Patentamt über das Ende der Schutzdauer informiert (sechs Monate davor). Für Enden vor
    dem 1. März 2018 nicht gerechnet (`none`).
    @key 10002180/p19a/abs1/satz1 -/
def informationSpaetestens (ende : Datum) : Option Datum :=
  if Datum.lt ende ⟨2018, 3, 1⟩ then none
  else
    let m := monatsIndex ende - 6
    some ⟨m / 12, m % 12 + 1, min ende.tag (Datum.tageImMonat (m / 12) (m % 12 + 1))⟩

/-! ## Zahlung der Erneuerungsgebühr (§ 24 Abs 2 PAG) -/

/-- Was eine Zahlung an einem Tag bewirkt. -/
inductive Zahlung where
  /-- Früher als ein Jahr vor dem Ende: noch nicht möglich. -/
  | zuFrueh
  /-- Rechtzeitig ohne Zuschlag. -/
  | rechtzeitig
  /-- Rechtzeitig nur mit 20 % Zuschlag. -/
  | mitZuschlag
  /-- Rechtzeitig; ob der Zuschlag anfällt, ist offen (verschobenes Ende, Frühjahr 2020). -/
  | zuschlagOffen
  /-- Nach den sechs Monaten. -/
  | zuSpaet
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Der früheste Zahlungstag, ein Jahr vor dem Ende (fehlt der Tag, der Monatsletzte). -/
def fruehesteZahlung (ende : Datum) : Datum :=
  ⟨ende.jahr - 1, ende.monat, min ende.tag (Datum.tageImMonat (ende.jahr - 1) ende.monat)⟩

/-- Fällt der Tag in die Zeit der Fristenunterbrechungen 2020 samt Verlängerung bis Ende Oktober? -/
def fruehjahr2020 (d : Datum) : Bool := Datum.le ⟨2020, 3, 16⟩ d && Datum.le d ⟨2020, 10, 31⟩

/-- § 24 Abs 2 PAG: Zahlung am Tag `am` bei einem Ende der Schutzdauer am `ende`. Für Enden vor dem 1. September 2018 offen.
    @key 20003819/p24/abs2/satz1
    @key 20003819/p24/abs2/satz2 -/
def zahlung (f : Fristfunktion) (k : Fristkalender) (ende am : Datum) : Zahlung :=
  if Datum.lt ende neueSchutzdauerAb then .offen
  else
    let nach := ende.plusMonate 6
    let nachEnde := f.ende k nach.toTag
    if am.lt (fruehesteZahlung ende) then .zuFrueh
    else if am.le ende then .rechtzeitig
    else if nachEnde.rechtzeitig am.toTag = .ja then
      if (f.ende k ende.toTag).rechtzeitig am.toTag = .nein && !fruehjahr2020 ende then .mitZuschlag else .zuschlagOffen
    else if nachEnde.rechtzeitig am.toTag = .offen || fruehjahr2020 nach then .offen
    else .zuSpaet

/-- Die Art der Marke für die Gebühr. -/
inductive Markenart where
  | einzelmarke
  | verbandsOderGewaehrleistungsmarke
  deriving DecidableEq, Repr

/-- § 24 Abs 1 PAG in Cent.
    @key 20003819/p24/abs1 -/
def erneuerungsgebuehrCent : Markenart → Nat
  | .einzelmarke => 70000
  | .verbandsOderGewaehrleistungsmarke => 130000

/-- Die Erneuerungsgebühr samt Zuschlag für diese Zahlung; `none`, wo die Zahlung nicht möglich, verspätet oder offen ist. -/
def faelligerBetragCent (a : Markenart) : Zahlung → Option Nat
  | .rechtzeitig => some (erneuerungsgebuehrCent a)
  | .mitZuschlag => some (erneuerungsgebuehrCent a * 120 / 100)
  | .zuFrueh | .zuSpaet | .zuschlagOffen | .offen => none

/-- Für eine nach dem 1. September 2018 laufende Schutzdauer (Anmeldetag 4. März 2016, erste Erneuerung am 4. März 2026, ein Mittwoch):
    bis zum Ende ohne Zuschlag, am Tag danach mit Zuschlag, nach sechs Monaten zu spät. -/
theorem zuschlag_erst_nach_dem_ende :
    let f : Fristfunktion := .handlung .keine
    let e := schutzendeDatum ⟨2016, 3, 4⟩ 0
    e = ⟨2026, 3, 4⟩ ∧
    zahlung f argKalender e ⟨2025, 3, 3⟩ = .zuFrueh ∧ zahlung f argKalender e ⟨2025, 3, 4⟩ = .rechtzeitig ∧
    zahlung f argKalender e ⟨2026, 3, 4⟩ = .rechtzeitig ∧ zahlung f argKalender e ⟨2026, 3, 5⟩ = .mitZuschlag ∧
    zahlung f argKalender e ⟨2026, 9, 4⟩ = .mitZuschlag ∧ zahlung f argKalender e ⟨2026, 9, 5⟩ = .zuSpaet ∧
    faelligerBetragCent .einzelmarke (zahlung f argKalender e ⟨2026, 3, 4⟩) = some 70000 ∧
    faelligerBetragCent .einzelmarke (zahlung f argKalender e ⟨2026, 3, 5⟩) = some 84000 ∧
    faelligerBetragCent .verbandsOderGewaehrleistungsmarke (zahlung f argKalender e ⟨2026, 3, 5⟩) = some 156000 := by decide

/-! ## Vor dem 1. September 2018 registrierte Marken (§ 77d) -/

/-- Der letzte Tag des Monats. -/
def letzterTagMonat (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- Die erste Fälligkeit ab dem 1. September 2018 einer vor diesem Tag registrierten Marke nach dem alten § 19 (Kopf): zehn
    Jahre (oder ein Vielfaches) nach dem letzten Tag des Registrierungsmonats. -/
def altesEnde (registrierung : Datum) : Datum :=
  let m := letzterTagMonat registrierung
  let j := if Datum.lt (m.plusJahre 10) neueSchutzdauerAb then
      (if Datum.lt (m.plusJahre 20) neueSchutzdauerAb then 30 else 20)
    else 10
  letzterTagMonat ⟨m.jahr + j, m.monat, 1⟩

/-- Die erste Fälligkeit nach dem neuen § 19 (Anmeldetag plus zehn Jahre oder Vielfaches), die nach `alt` liegt. -/
def naechstesNeuesEnde (anmeldetag alt : Datum) : Datum :=
  let n := (List.range 8).find? (fun n => Datum.lt alt (schutzendeDatum anmeldetag n))
  schutzendeDatum anmeldetag (n.getD 8)

/-- § 77d Abs 2: die Ermäßigung der Erneuerungsgebühr in Prozent, wenn die Zeit von der alten Fälligkeit bis zur nächsten neuen kürzer
    als 9, 8, … 1 Jahr ist (je 10 Prozentpunkte, höchstens 90).
    @key 10002180/p77d/abs1
    @key 10002180/p77d/abs2/satz1
    @key 10002180/p77d/abs2/z1
    @key 10002180/p77d/abs2/z2
    @key 10002180/p77d/abs2/z3
    @key 10002180/p77d/abs2/z4
    @key 10002180/p77d/abs2/z5
    @key 10002180/p77d/abs2/z6
    @key 10002180/p77d/abs2/z7
    @key 10002180/p77d/abs2/z8
    @key 10002180/p77d/abs2/z9 -/
def ermaessigungProzent (alt neu : Datum) : Nat :=
  10 * ((List.range 9).filter (fun j => Datum.lt neu (alt.plusJahre (j + 1)))).length

/-- Die ermäßigte Gebühr in Cent (§ 77d Abs 2 mit § 24 Abs 1 PAG). -/
def uebergangsgebuehrCent (a : Markenart) (alt neu : Datum) : Nat :=
  erneuerungsgebuehrCent a * (100 - ermaessigungProzent alt neu) / 100

/-- Beispiel zur Umstellung: angemeldet am 4. März 2011, registriert am 20. Juli 2011: nächste Fälligkeit am 31. Juli 2021, danach
    am 4. März 2031; die Zeit dazwischen ist länger als neun Jahre und daher voll zu zahlen. Angemeldet im Jänner 2012 und im Jänner
    2013 registriert: nur 9 Jahre, 10 % weniger. -/
example :
    altesEnde ⟨2011, 7, 20⟩ = ⟨2021, 7, 31⟩ ∧ naechstesNeuesEnde ⟨2011, 3, 4⟩ (altesEnde ⟨2011, 7, 20⟩) = ⟨2031, 3, 4⟩ ∧
    ermaessigungProzent ⟨2021, 7, 31⟩ ⟨2031, 3, 4⟩ = 0 ∧ ermaessigungProzent ⟨2023, 1, 31⟩ ⟨2032, 1, 9⟩ = 10 ∧
    ermaessigungProzent ⟨2023, 1, 31⟩ ⟨2023, 7, 31⟩ = 90 ∧ ermaessigungProzent ⟨2023, 1, 31⟩ ⟨2032, 1, 31⟩ = 0 ∧
    ermaessigungProzent ⟨2023, 1, 31⟩ ⟨2032, 1, 30⟩ = 10 ∧
    uebergangsgebuehrCent .einzelmarke ⟨2023, 1, 31⟩ ⟨2023, 7, 31⟩ = 7000 ∧
    altesEnde ⟨2007, 5, 2⟩ = ⟨2027, 5, 31⟩ ∧ altesEnde ⟨1996, 9, 1⟩ = ⟨2026, 9, 30⟩ ∧
    altesEnde ⟨2008, 8, 10⟩ = ⟨2028, 8, 31⟩ ∧ altesEnde ⟨2008, 9, 10⟩ = ⟨2018, 9, 30⟩ := by decide

/-! ## Gebühren der Anmeldung und Eintragungen (§§ 22 und 28 PAG) -/

/-- § 22 Abs 1 und 2 PAG: Anmeldegebühr samt Klassengebühr in Cent. `klassen`: Zahl der Klassen. Schriftengebühren sind nicht enthalten.
    @key 20003819/p22/abs1
    @key 20003819/p22/abs2 -/
def anmeldegebuehrCent (a : Markenart) (elektronisch : Bool) (klassen : Nat) : Nat :=
  let grund := match a with
    | .einzelmarke => 27000
    | .verbandsOderGewaehrleistungsmarke => 45000
  grund - (if elektronisch then 2000 else 0) + 7500 * (klassen - 3)

/-- § 22 Abs 3 und 4 PAG: Rückzahlung in Cent, wenn die Anmeldung nicht zur Registrierung führt; bei Rücknahme vor einem
    Mängelbehebungsauftrag (der nicht nur Gebühren betrifft) das Eineinhalbfache.
    @key 20003819/p22/abs3
    @key 20003819/p22/abs4 -/
def rueckzahlungCent (a : Markenart) (zurueckgezogenVorMaengelauftrag : Bool) : Nat :=
  let grund := match a with
    | .einzelmarke => 7000
    | .verbandsOderGewaehrleistungsmarke => 10000
  if zurueckgezogenVorMaengelauftrag then grund * 3 / 2 else grund

/-- Die frühe Rücknahme bringt mehr zurück. -/
theorem ruecktritt_vor_maengelauftrag_bringt_mehr (a : Markenart) : rueckzahlungCent a false < rueckzahlungCent a true := by
  cases a <;> decide

/-- Was nach § 22 Abs 5 PAG bei unvollständiger Klassengebühr geschieht. -/
inductive Klassenfolge where
  /-- Alle Klassengebühren bezahlt. -/
  | vollstaendig
  /-- Der Anmelder wird aufgefordert zu zahlen oder einzuschränken. -/
  | aufforderung
  /-- Nur die bezahlten Klassen bleiben (Einschränkung). -/
  | eingeschraenkt
  /-- Die Anmeldung ist zur Gänze zurückzuweisen. -/
  | zurueckweisen
  deriving DecidableEq, Repr

/-- § 22 Abs 5 PAG: `aufgefordert`: amtliche Aufforderung ergangen; `nachgezahlt`: fehlende Gebühren entrichtet; `beschraenkt`: auf die
    bezahlten Klassen beschränkt.
    @key 20003819/p22/abs5 -/
def klassengebuehrFolge (vollBezahlt aufgefordert nachgezahlt beschraenkt : Bool) : Klassenfolge :=
  if vollBezahlt || nachgezahlt then .vollstaendig
  else if !aufgefordert then .aufforderung
  else if beschraenkt then .eingeschraenkt
  else .zurueckweisen

/-- § 22 Abs 6 PAG: Teilungsgebühr in Cent.
    @key 20003819/p22/abs6 -/
def teilungsgebuehrCent : Nat := 20000

/-- Antrag nach § 28 Abs 1 PAG, der eine Marke betrifft. -/
inductive Registerantrag where
  /-- Änderung des Namens oder der Firma (Z 3). -/
  | namensaenderung
  /-- Wechsel des Anmelders oder Inhabers, Lizenz, Pfandrecht oder sonstiges Recht (Z 4). -/
  | inhaberLizenzPfand
  /-- Inhaberwechsel bei Verbands- oder Gewährleistungsmarke. -/
  | verbandsInhaberwechsel
  /-- Streitanmerkung. -/
  | streitanmerkung
  /-- Weiterbehandlung. -/
  | weiterbehandlung
  /-- Wiedereinsetzung in den vorigen Stand. -/
  | wiedereinsetzung
  deriving DecidableEq, Repr

/-- § 28 Abs 1 PAG: Betrag in Cent je Schutzrecht.
    @key 20003819/p28/abs1/satz1
    @key 20003819/p28/abs1/z3
    @key 20003819/p28/abs1/z4
    @key 20003819/p28/abs1/z5 -/
def registerGebuehrJeRechtCent : Registerantrag → Nat
  | .namensaenderung => 4000
  | .inhaberLizenzPfand => 8500
  | .verbandsInhaberwechsel => 35500
  | .streitanmerkung => 4000
  | .weiterbehandlung => 15000
  | .wiedereinsetzung => 22000

/-- § 28 Abs 2 PAG: Gesamtbetrag in Cent für `schutzrechte` gleichartige Schutzrechte eines Antrags: je Schutzrecht, die Gebühr für die
    Namensänderung aber nur einmal.
    @key 20003819/p28/abs2/satz1
    @key 20003819/p28/abs2/satz2 -/
def registerGebuehrCent (a : Registerantrag) (schutzrechte : Nat) : Nat :=
  if a == .namensaenderung then (if schutzrechte == 0 then 0 else registerGebuehrJeRechtCent a)
  else schutzrechte * registerGebuehrJeRechtCent a

/-- Beispiele zu den Gebühren: elektronisch mit drei Klassen 250 Euro, mit fünf 400; schriftlich 270; die Verbandsmarke 450;
    mit den 44 Euro Schriftengebühren (Angabe des Patentamts) sind es 294 Euro. -/
example :
    anmeldegebuehrCent .einzelmarke true 3 = 25000 ∧ anmeldegebuehrCent .einzelmarke true 1 = 25000 ∧
    anmeldegebuehrCent .einzelmarke true 4 = 32500 ∧ anmeldegebuehrCent .einzelmarke true 5 = 40000 ∧
    anmeldegebuehrCent .einzelmarke false 3 = 27000 ∧ anmeldegebuehrCent .einzelmarke true 3 + 4400 = 29400 ∧
    anmeldegebuehrCent .verbandsOderGewaehrleistungsmarke false 3 = 45000 ∧
    anmeldegebuehrCent .verbandsOderGewaehrleistungsmarke true 4 = 50500 ∧
    rueckzahlungCent .einzelmarke false = 7000 ∧ rueckzahlungCent .einzelmarke true = 10500 ∧
    rueckzahlungCent .verbandsOderGewaehrleistungsmarke false = 10000 ∧
    rueckzahlungCent .verbandsOderGewaehrleistungsmarke true = 15000 ∧
    klassengebuehrFolge true false false false = .vollstaendig ∧ klassengebuehrFolge false false false false = .aufforderung ∧
    klassengebuehrFolge false true true false = .vollstaendig ∧ klassengebuehrFolge false true false true = .eingeschraenkt ∧
    klassengebuehrFolge false true false false = .zurueckweisen ∧ teilungsgebuehrCent = 20000 ∧
    registerGebuehrCent .inhaberLizenzPfand 1 = 8500 ∧ registerGebuehrCent .inhaberLizenzPfand 3 = 25500 ∧
    registerGebuehrCent .namensaenderung 3 = 4000 ∧ registerGebuehrCent .namensaenderung 0 = 0 ∧
    registerGebuehrCent .verbandsInhaberwechsel 1 = 35500 ∧ registerGebuehrCent .streitanmerkung 2 = 8000 ∧
    registerGebuehrCent .weiterbehandlung 1 = 15000 ∧ registerGebuehrCent .wiedereinsetzung 1 = 22000 := by decide

/-- Informationsschreiben, Monatsende und Wochenende, Frühjahr 2020. -/
example :
    let f : Fristfunktion := .handlung .keine
    informationSpaetestens ⟨2026, 3, 4⟩ = some ⟨2025, 9, 4⟩ ∧ informationSpaetestens ⟨2026, 8, 31⟩ = some ⟨2026, 2, 28⟩ ∧
    informationSpaetestens ⟨2018, 2, 28⟩ = none ∧ informationSpaetestens ⟨2018, 3, 1⟩ = some ⟨2017, 9, 1⟩ ∧
    schutzendeDatum ⟨2020, 2, 29⟩ 0 = ⟨2030, 2, 28⟩ ∧
    zahlung f argKalender ⟨2018, 8, 31⟩ ⟨2018, 8, 31⟩ = .offen ∧ zahlung f argKalender ⟨2018, 9, 1⟩ ⟨2018, 9, 1⟩ = .rechtzeitig ∧
    zahlung f argKalender ⟨2020, 4, 6⟩ ⟨2020, 4, 7⟩ = .zuschlagOffen ∧
    zahlung f argKalender ⟨2020, 4, 6⟩ ⟨2020, 10, 7⟩ = .offen ∧
    faelligerBetragCent .einzelmarke .zuschlagOffen = none ∧ faelligerBetragCent .einzelmarke .zuSpaet = none := by decide

/-- Grenzen: Informationsschreiben im Schaltjahr, früheste Zahlung, Fristen 2020, Karfreitag offen und Übergangsrecht. -/
example :
    informationSpaetestens ⟨2020, 8, 31⟩ = some ⟨2020, 2, 29⟩ ∧
    informationSpaetestens ⟨2032, 8, 31⟩ = some ⟨2032, 2, 29⟩ ∧
    fruehesteZahlung ⟨2028, 2, 29⟩ = ⟨2027, 2, 28⟩ ∧
    fruehjahr2020 ⟨2019, 3, 16⟩ = false ∧
    fruehjahr2020 ⟨2020, 3, 15⟩ = false ∧
    fruehjahr2020 ⟨2020, 3, 16⟩ = true ∧
    fruehjahr2020 ⟨2020, 3, 17⟩ = true ∧
    fruehjahr2020 ⟨2020, 10, 31⟩ = true ∧
    fruehjahr2020 ⟨2020, 11, 1⟩ = false ∧
    fruehjahr2020 ⟨2021, 10, 31⟩ = false ∧
    zahlung (.handlung .art5) argKalender ⟨2025, 10, 3⟩ ⟨2026, 4, 7⟩ = .offen ∧
    altesEnde ⟨1998, 1, 10⟩ = ⟨2028, 1, 31⟩ ∧
    altesEnde ⟨1999, 1, 10⟩ = ⟨2019, 1, 31⟩ ∧
    naechstesNeuesEnde ⟨2011, 3, 4⟩ ⟨2031, 3, 4⟩ = ⟨2041, 3, 4⟩ ∧
    naechstesNeuesEnde ⟨2000, 1, 1⟩ ⟨2070, 6, 1⟩ = ⟨2080, 1, 1⟩ ∧
    naechstesNeuesEnde ⟨2000, 1, 1⟩ ⟨2085, 1, 1⟩ = ⟨2090, 1, 1⟩ ∧
    uebergangsgebuehrCent .einzelmarke ⟨2023, 1, 31⟩ ⟨2032, 1, 31⟩ = 70000 := by decide

end AustrianLawLean.MarkSchG.Schutzdauer
