import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fassungsstichtag
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Schutzfrist: Leistungen der Krankenversicherung während und nach der Versicherung (§ 122 ASVG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (in Kraft seit 1. Juli 2017), CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 122
(`NOR40190883`). Vor dem 1. Juli 2017 antwortet das Modul `offen`.

Zitate:
* **§ 122 Abs 1 lit a, lit b ASVG:** „während der Versicherung oder“ „vor dem auf das Ende der Versicherung nächstfolgenden
  Arbeitstag“ „eingetreten ist (§ 120).“
* **§ 122 Abs 2 Z 2 Satz 1 ASVG:** „an Personen, die innerhalb der letzten zwölf Monate vor dem Ausscheiden aus der durch eine
  Beschäftigung (ein Lehr- oder Ausbildungsverhältnis) begründeten Pflichtversicherung mindestens 26 Wochen oder unmittelbar vorher
  mindestens sechs Wochen versichert waren und sogleich nach dem Ausscheiden aus der Pflichtversicherung erwerbslos geworden sind,
  wenn der Versicherungsfall während der Erwerbslosigkeit und binnen sechs Wochen nach dem Ausscheiden aus der Pflichtversicherung
  eintritt.“
* **§ 122 Abs 2 Z 2 Satz 2 ASVG:** „War der Versicherte im Zeitpunkt des Ausscheidens aus der Pflichtversicherung infolge Krankheit
  arbeitsunfähig oder bestand zu diesem Zeitpunkt Anspruch auf Wochengeld, so beginnt die Frist von sechs Wochen erst ab dem Erlöschen
  des Anspruches auf Krankengeld (Anstaltspflege) bzw. Wochengeld zu laufen.“
* **§ 122 Abs 3 Satz 1 ASVG:** „wenn der Versicherungsfall nach dem Ende der Pflichtversicherung eintritt und der Beginn der 32. Woche
  vor dem Eintritt des Versicherungsfalles in den Zeitraum des Bestandes der beendeten Pflichtversicherung, die mindestens 13 Wochen
  bzw. drei Kalendermonate ununterbrochen gedauert haben muß, fällt;“
* **§ 122 Abs 3a ASVG:** „die Erkrankung innerhalb von sechs Wochen nach dem Ende der Anspruchsberechtigung eintritt und kein anderer
  Anspruch auf Leistungen einer gesetzlichen Krankenversicherung oder einer Krankenfürsorgeeinrichtung eines öffentlich-rechtlichen
  Dienstgebers gegeben ist.“
* **§ 122 Abs 4 Satz 3 ASVG:** „In sonstigen Fällen werden Leistungen nach Abs. 2 Z. 2 sowie nach Abs. 3 und 3a nicht gewährt, sobald
  die betreffende Person auf Grund dieses Bundesgesetzes oder auf Grund anderer gesetzlicher Vorschrift in der Krankenversicherung
  versichert ist oder wenn sie sich ins Ausland begibt.“

* **§ 21a Abs 1 Satz 1 AlVG:** „Das aus vorübergehender Erwerbstätigkeit erzielte Nettoeinkommen in einem Kalendermonat ist auf das an
  den verbleibenden Anspruchstagen gebührende Arbeitslosengeld in diesem Kalendermonat anzurechnen.“ (AlVG, Gesetzesnummer
  `10008407`, `NOR40053737`.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) und VfGH abgefragt am 28. Dezember 2026 (‚ASVG §122‘: 16 Treffer OGH, 2 Treffer VfGH; 10 Rechtssätze gelesen). VwGH nicht
abgefragt.
* **OGH RS0111539** (`ECLI:AT:OGH0002:1999:RS0111539`): »Sämtliche Leistungen daraus stehen nur zu, wenn zu diesem Zeitpunkt ein aufrechtes Versicherungsverhältnis besteht.« (Mutterschaft: nicht die Entbindung zählt, sondern der Versicherungsfall acht Wochen davor.)
* **OGH RS0119270** (`ECLI:AT:OGH0002:2004:RS0119270`): »Das "aufrechte Beschäftigungsverhältnis" im Sinne des § 122 Abs 2 Z 2 iVm § 122 Abs 4 ASVG ist als aufrechtes (Pflicht-)Versicherungsverhältnis zu verstehen.«
* **OGH RS0126441** (`ECLI:AT:OGH0002:2010:RS0126441`): »Der Gesetzgeber wollte gemäß § 122 Abs 3 Satz 2 zweiter Fall ASVG den erweiterten Wochengeldanspruch ausschließen, wenn das Dienstverhältnis auf eine der dort genannten „schädlichen“ Beendigungsarten aufgelöst oder die Beschäftigung „aus einem dieser Gründe“ nicht wieder aufgenommen wird.«
* **OGH RS0124418** (`ECLI:AT:OGH0002:2008:RS0124418`): »Da die Auflösung des Arbeitsverhältnisses bereits in der ersten Alternative geregelt ist, muss die Wortfolge „aus einem dieser Gründe" in der zweiten Alternative des § 122 Abs 3 Satz 2 ASVG im Sinne von Fällen interpretiert werden, in denen das Arbeitsverhältnis zwar nicht aufgelöst, aber eine insoweit vergleichbare Konstellation vorliegt«.
* **OGH RS0083759** (`ECLI:AT:OGH0002:1993:RS0083759`): »Daß in Schutzfristfällen des § 122 Abs 2 Z 2 ASVG Leistungen nicht gewährt werden, wenn sich die betreffende Person ins Ausland begibt (§ 122 Abs 4 ASVG), stellt sich als eine Ausnahme von der Regel des § 89 Abs 1 Z 3 ASVG dar«.
* **VfGH G312/2015** (`ECLI:AT:VFGH:2015:G312.2015`, 25. September 2015): Antrag gegen § 122 Abs 3 als zu eng gefasst zurückgewiesen; die
  Bestimmung blieb.
* Zur Frage, ob der Samstag ein ‚Arbeitstag‘ im Sinn des Abs 1 lit b ist, wurde in der Volltextsuche (OGH, 28. Dezember 2026,
  ‚nächstfolgenden Arbeitstag‘ ‚§ 122‘ 16 Treffer, mit ‚Samstag‘ 0 Treffer) keine Entscheidung gefunden.

## Annahmen und Lesarten

* **Abs 2 Z 3:** Die Eigenschaft ‚nach § 21a AlVG kein Anspruch‘ wird für den Tag des Versicherungsfalls gefragt, weil § 21a das
  Einkommen eines Monats auf die Anspruchstage dieses Monats anrechnet. Eine Frist nennt Z 3 nicht.
* **Arbeitstag:** Sonntag und Feiertag nach dem ARG sind keine Arbeitstage. Ob der Samstag einer ist, ist offen; beide Lesarten
  werden gerechnet, bei Abweichung `offen`.
* **Wortlautfragen:** Abs 3 Satz 2 nennt noch das Karenzgeld nach dem KGG (heute Kinderbetreuungsgeld); Abs 4 Satz 4 nennt Abs 3a
  nicht, die dort genannten Versicherungen beenden daher nach dem Wortlaut den Schutz nach Abs 3a.
* Der Eintritt der Krankheit ist ein Ereignis: Die sechs Wochen verschieben sich nicht auf den nächsten Werktag.
* Sechs Wochen sind 42 Tage, 26 Wochen sind 182 Tage; 32 Wochen vorher sind 224 Tage.
* Die Zuverdienstgrenze des Abs 4 ist für 2026 708,74 € (BGBl. II Nr. 263/2025) und für 2027 741,34 € (BGBl. II Nr. 386/2026,
  im RIS nachgelesen); für andere Jahre `offen`.
* Fällt der letzte Tag der Frist in die Zeit vom 22. März bis 30. April 2020, ist er wegen § 2 1. COVID-19-JuBG `offen`.
* Berührt ein Sachverhalt das Ausland: In der EU, im EWR und in der Schweiz geht die Verordnung (EG) Nr. 883/2004 vor, mit manchen
  Staaten bestehen Abkommen über soziale Sicherheit. Beides rechnet das Modell nicht.

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen

* @nicht-modelliert 10008147/p122/abs5: Sprachregelung (‚Versicherte‘ umfasst die ausgeschiedenen Anspruchsberechtigten), ohne eigene Rechtsfolge.
-/

-- Modultabelle: § 122 ASVG (Schutzfristen nach Ende der Versicherung), OGH RS0111539, RS0119270, RS0126441 | `asvg_schutz_grenze_sechs_wochen`, `asvg_dreia_selbstversicherung_beendet`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Schutzfrist122

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Fassungsstichtag
open AustrianLawLean.AVG.Fristen (Tag wtNr)

/-- Beginn der geltenden Fassung des § 122 (BGBl. I Nr. 30/2017). -/
def stichtag : Datum := ⟨2017, 7, 1⟩

/-- Alle Voraussetzungen zugleich (`und` über die Liste). -/
private def alle (ws : List Wertung) : Wertung := ws.foldl und ja

/-! ## Abs 1: während der Versicherung und bis zum nächsten Arbeitstag -/

/-- Kein Arbeitstag: Sonntag, Feiertag nach dem ARG, je nach Lesart auch der Samstag. -/
def arbeitsfrei (samstagFrei : Bool) (t : Tag) : Bool :=
  wtNr t == 6 || (samstagFrei && wtNr t == 5) || anerkannterFeiertag (argKalender .offen) t

/-- Der auf `ende` nächstfolgende Arbeitstag, als Tageszahl (höchstens 14 Tage gesucht). -/
def naechsterArbeitstag (samstagFrei : Bool) (ende : Datum) : Tag :=
  verschiebeP (arbeitsfrei samstagFrei) 14 (ende.toTag + 1)

/-- § 122 Abs 1 lit a und b: Tritt der Versicherungsfall am `vf` in dieser Versicherung ein, die mit `beginn` begann und mit `ende`
endet? Vor dem Beginn `nein` (für eine schon bestehende Krankheit siehe `gedecktKrankheit`; andere Versicherungen sind nicht
gefragt), bis zum Ende `ja`, danach nur vor dem nächsten Arbeitstag. Ist der Samstag dabei entscheidend, `offen`; ebenso, wenn die
Versicherung vor ihrem Beginn endet.
    @key 10008147/p122/abs1 -/
def gedecktAbs1 (beginn ende vf : Datum) : Wertung :=
  seit stichtag vf
    (if ende.lt beginn then offen
     else if vf.lt beginn then nein
     else if vf.le ende then ja
     else if vf.toTag < naechsterArbeitstag false ende then ja
     else if naechsterArbeitstag true ende ≤ vf.toTag then nein
     else offen)

/-- Vom Beginn bis zum letzten Tag der Versicherung gedeckt, auch ohne Arbeitstagfrage. -/
theorem asvg_abs1_waehrend_versicherung (b e v : Datum) (h : v.le e = true) (hb : v.lt b = false) (he : e.lt b = false)
    (h2 : v.lt stichtag = false) : gedecktAbs1 b e v = ja := by
  simp [gedecktAbs1, seit, h, hb, he, h2]

/-- Vor dem Beginn der Versicherung nicht gedeckt, auch wenn er vor dem Ende liegt. -/
example : gedecktAbs1 ⟨2026, 3, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 2, 28⟩ = nein ∧ gedecktAbs1 ⟨2026, 3, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 3, 1⟩ = ja ∧
    gedecktAbs1 ⟨2026, 7, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 3, 1⟩ = offen := by decide +kernel

/-- Endet die Versicherung am Freitag, 11. Dezember 2026, so sind Samstag und Sonntag offen (arbeitet man am Samstag, ist er schon
der nächste Arbeitstag) und der Montag nicht mehr gedeckt. -/
example : gedecktAbs1 ⟨2026, 1, 1⟩ ⟨2026, 12, 11⟩ ⟨2026, 12, 12⟩ = offen ∧
    gedecktAbs1 ⟨2026, 1, 1⟩ ⟨2026, 12, 11⟩ ⟨2026, 12, 13⟩ = offen ∧
    gedecktAbs1 ⟨2026, 1, 1⟩ ⟨2026, 12, 11⟩ ⟨2026, 12, 14⟩ = nein := by decide +kernel

/-- § 122 Abs 1 Schlussteil Satz 2: Eine Krankheit, die bei Beginn der Versicherung schon bestand, ist mitgedeckt, obwohl der
Versicherungsfall vor der Versicherung eingetreten ist. `bestehtBeiBeginn` zählt nur für eine Krankheit, die vor `beginn` begann;
sonst entscheidet lit a und b.
    @key 10008147/p122/abs1/s1/satz2 -/
def gedecktKrankheit (beginn ende krankheitBeginn : Datum) (bestehtBeiBeginn : Wertung) : Wertung :=
  if krankheitBeginn.lt beginn then seit stichtag beginn bestehtBeiBeginn else gedecktAbs1 beginn ende krankheitBeginn

/-- Die schon bestehende Krankheit ist gedeckt, eine bereits ausgeheilte nicht; eine während der Versicherung begonnene auch. -/
theorem asvg_vorerkrankung_gedeckt :
    gedecktKrankheit ⟨2026, 3, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 1, 5⟩ ja = ja ∧
    gedecktKrankheit ⟨2026, 3, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 1, 5⟩ nein = nein ∧
    gedecktKrankheit ⟨2026, 3, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 4, 5⟩ nein = ja := by decide +kernel

/-- § 122 Abs 1 Schlussteil Satz 3: Über das Ende der Versicherung hinaus werden die Leistungen weitergewährt, solange die
Voraussetzungen gegeben sind. Ohne gedeckten Beginn nicht.
    @key 10008147/p122/abs1/s1/satz3 -/
def weitergewaehrt (gedeckt : Wertung) (voraussetzungenNoch : Wertung) : Wertung := und gedeckt voraussetzungenNoch

theorem asvg_weiter_solange (v : Wertung) : weitergewaehrt ja v = v ∧ weitergewaehrt nein v = nein := by
  cases v <;> decide

/-! ## Abs 2 Z 1: während eines laufenden Anspruchs -/

/-- Die Lagen der lit a bis d. -/
inductive Lage where
  /-- lit a: erste drei Tage der Arbeitsunfähigkeit ohne Krankengeld (§ 138 Abs 1). -/
  | ersteDreiTage
  /-- lit b: Anspruch auf Kranken-, Wochen- oder Wiedereingliederungsgeld, auch ruhend. -/
  | geldanspruch
  /-- lit c: Anstaltspflege, Kurheim oder Sonderkrankenanstalt auf Rechnung eines Versicherungsträgers. -/
  | anstaltspflege
  /-- lit d: Ersatz der Verpflegskosten (§ 131) oder Pflegekostenzuschuss (§ 150). -/
  | verpflegskostenErsatz
  | keine
  deriving DecidableEq, Repr

/-- § 122 Abs 2 Z 1: Wer Anspruch aus Krankheit, Arbeitsunfähigkeit oder Mutterschaft hat (nicht nach Abs 3 entstanden) und in
einer Lage der lit a bis d ist, hat die Leistungen.
    @key 10008147/p122/abs2/z1 -/
def gedecktZ1 (anspruch ausAbs3 : Bool) (lage : Lage) : Bool := anspruch && !ausAbs3 && lage != .keine

/-- Ein Anspruch nach Abs 3 trägt Z 1 nicht; ohne Lage auch keiner. -/
theorem asvg_z1_nicht_aus_abs3 (a : Bool) (l : Lage) :
    gedecktZ1 a true l = false ∧ gedecktZ1 a false .keine = false ∧
    (gedecktZ1 true false l = true ↔ l ≠ .keine) := by
  cases a <;> cases l <;> decide

/-! ## Abs 2 Z 2: sechs Wochen nach dem Ausscheiden aus der Pflichtversicherung -/

/-- Die Angaben zum Ausscheiden. -/
structure Ausscheiden where
  /-- Pflichtversicherung aus einer Beschäftigung, einem Lehr- oder Ausbildungsverhältnis. -/
  ausBeschaeftigung : Bool
  /-- Versicherungstage in den letzten zwölf Monaten vor dem Ausscheiden. -/
  tageIn12Monaten : Nat
  /-- Ununterbrochene Versicherungstage unmittelbar vor dem Ausscheiden. -/
  tageUnmittelbar : Nat
  /-- Sogleich erwerbslos geworden. -/
  sogleichErwerbslos : Wertung
  /-- Letzter Tag der Pflichtversicherung. -/
  ende : Datum
  /-- Bei Arbeitsunfähigkeit oder Wochengeld beim Ausscheiden: Tag, an dem der Anspruch auf Krankengeld (Anstaltspflege) oder
  Wochengeld erlischt. -/
  anspruchErlischt : Option Datum
  /-- Tage eines Präsenz-, Ausbildungs- oder Zivildienstes (lit a). -/
  praesenzTage : Nat
  /-- Tage eines Anspruchsverlustes auf Arbeitslosengeld nach §§ 10, 11 oder 25 Abs 2 AlVG (lit b). -/
  sperreTage : Nat

/-- § 122 Abs 2 Z 2 Satz 1: 26 Wochen in den letzten zwölf Monaten **oder** unmittelbar vorher sechs Wochen.
    @key 10008147/p122/abs2/z2/satz1 -/
def vorversicherung (a : Ausscheiden) : Bool := decide (182 ≤ a.tageIn12Monaten) || decide (42 ≤ a.tageUnmittelbar)

/-- § 122 Abs 2 Z 2 lit a und b: Um so viele Tage verlängern sich die sechs Wochen.
    @key 10008147/p122/abs2/z2/lita
    @key 10008147/p122/abs2/z2/litb -/
def verlaengerung (praesenzTage sperreTage : Nat) : Nat := praesenzTage + (sperreTage - 42)

/-- § 122 Abs 2 Z 2 Satz 2 und 3: Tag, an dem die Frist zu laufen beginnt, und ihr letzter Tag.
    @key 10008147/p122/abs2/z2/satz2
    @key 10008147/p122/abs2/z2/satz3 -/
def fristende (a : Ausscheiden) : Datum :=
  (a.anspruchErlischt.getD a.ende).plusTage (42 + verlaengerung a.praesenzTage a.sperreTage)

/-- Die Zeit, für die § 2 1. COVID-19-JuBG Fristen hemmte. -/
def covidFrist (d : Datum) : Bool := (⟨2020, 3, 22⟩ : Datum).le d && d.le ⟨2020, 4, 30⟩

/-- § 122 Abs 2 Z 2 (ohne die Ausschlüsse des Abs 4, dafür `mitAbs4`): Schutz für einen Versicherungsfall am `vf`. `waehrendErwerbslos` sagt, ob die Person am `vf` erwerbslos ist.
    @key 10008147/p122/abs2 -/
def gedecktZ2 (a : Ausscheiden) (waehrendErwerbslos : Wertung) (vf : Datum) : Wertung :=
  seit stichtag vf
    (if covidFrist (fristende a) then offen
     else alle [ofBool a.ausBeschaeftigung, ofBool (vorversicherung a), a.sogleichErwerbslos, waehrendErwerbslos,
       ofBool (a.ende.lt vf && vf.le (fristende a))])

/-- Die Grenzfälle: ohne 26 Wochen und ohne sechs Wochen davor kein Schutz; 182 Tage oder 42 Tage genügen. -/
theorem asvg_vorversicherung_grenzen :
    vorversicherung ⟨true, 181, 41, ja, ⟨2026, 3, 31⟩, none, 0, 0⟩ = false ∧
    vorversicherung ⟨true, 182, 0, ja, ⟨2026, 3, 31⟩, none, 0, 0⟩ = true ∧
    vorversicherung ⟨true, 0, 42, ja, ⟨2026, 3, 31⟩, none, 0, 0⟩ = true := by decide

/-- Am 42. Tag nach dem Ausscheiden (12. Mai 2026) noch gedeckt, am 43. nicht mehr; das Ende rückt nicht auf einen Werktag. -/
theorem asvg_schutz_grenze_sechs_wochen :
    let a : Ausscheiden := ⟨true, 200, 100, ja, ⟨2026, 3, 31⟩, none, 0, 0⟩
    fristende a = ⟨2026, 5, 12⟩ ∧ gedecktZ2 a ja ⟨2026, 5, 12⟩ = ja ∧ gedecktZ2 a ja ⟨2026, 5, 13⟩ = nein ∧
    gedecktZ2 a ja ⟨2026, 3, 31⟩ = nein ∧ gedecktZ2 a nein ⟨2026, 4, 1⟩ = nein ∧ gedecktZ2 a offen ⟨2026, 4, 1⟩ = offen := by
  decide +kernel

/-- Bei Arbeitsunfähigkeit beim Ausscheiden laufen die sechs Wochen erst ab dem Erlöschen des Krankengeldanspruchs. -/
theorem asvg_frist_ab_erloeschen :
    fristende ⟨true, 200, 100, ja, ⟨2026, 3, 31⟩, some ⟨2026, 6, 30⟩, 0, 0⟩ = ⟨2026, 8, 11⟩ := by decide +kernel

/-- Die Sperre verlängert nur um das, was über sechs Wochen hinausgeht; Dienstzeiten verlängern ganz. -/
theorem asvg_verlaengerung :
    verlaengerung 0 42 = 0 ∧ verlaengerung 0 43 = 1 ∧ verlaengerung 0 0 = 0 ∧ verlaengerung 180 56 = 194 := by decide

/-- § 122 Abs 2 Z 3: Wer nach § 21a AlVG keinen Anspruch auf Arbeitslosengeld oder Notstandshilfe hat, ist für Versicherungsfälle
nach dem Ende der Versicherung gedeckt. § 21a AlVG rechnet das Einkommen aus vorübergehender Erwerbstätigkeit eines
Kalendermonats auf die verbleibenden Anspruchstage dieses Monats an; die Eigenschaft ist also befristet und muss am Tag des
Versicherungsfalls vorliegen (`amVfOhneAnspruchNach21a`). Eine eigene Frist nennt Z 3 nicht. Die Behandlung dauert höchstens nach
§ 134 Abs 3.
    @key 10008147/p122/abs2/z3 -/
def gedecktZ3 (amVfOhneAnspruchNach21a : Wertung) (ende vf : Datum) : Wertung :=
  seit stichtag vf (und amVfOhneAnspruchNach21a (ofBool (ende.lt vf)))

theorem asvg_z3_am_versicherungsfall :
    gedecktZ3 ja ⟨2026, 3, 31⟩ ⟨2026, 4, 15⟩ = ja ∧ gedecktZ3 nein ⟨2026, 3, 31⟩ ⟨2026, 4, 15⟩ = nein ∧
    gedecktZ3 offen ⟨2026, 3, 31⟩ ⟨2026, 4, 15⟩ = offen ∧ gedecktZ3 ja ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ = nein := by
  decide +kernel

/-! ## Abs 3: Mutterschaft nach dem Ende der Pflichtversicherung -/

/-- Wie die Pflichtversicherung geendet hat. -/
inductive Beendigung where
  | einvernehmlich
  | kuendigungDurchDienstnehmerin
  | unberechtigterAustritt
  | verschuldeteEntlassung
  | sonst
  deriving DecidableEq, Repr

/-- § 122 Abs 3 Satz 2: Schädlich sind die vier genannten Arten, auch als Grund dafür, nach einem Karenzgeldbezug die Beschäftigung
nicht wieder aufzunehmen. Eine Karenz nach § 15 MSchG ist keine Beendigung (OGH RS0126441).
    @key 10008147/p122/abs3/satz2 -/
def schaedlich (ende : Beendigung) (nichtWiederaufgenommenAus : Option Beendigung) : Bool :=
  ende != .sonst || nichtWiederaufgenommenAus.any (· != .sonst)

/-- Jede der vier Beendigungen schließt aus. -/
theorem asvg_abs3_schaedliche_beendigung (e : Beendigung) :
    (schaedlich e none = false ↔ e = .sonst) ∧ schaedlich .sonst (some .einvernehmlich) = true := by
  cases e <;> decide

/-- Zählt die Dauer als ‚13 Wochen bzw. drei Kalendermonate‘? Ab 91 Tagen oder bei drei vollen Kalendermonaten `ja`; drei nicht
am Ersten beginnende Monate unter 91 Tagen `offen`. -/
def mindestdauer (beginn ende : Datum) : Wertung :=
  if ende.lt beginn then nein
  else if 91 ≤ ende.folgetag.toTag - beginn.toTag then ja
  else if (beginn.plusMonate 3).le ende.folgetag then (if beginn.tag = 1 then ja else offen)
  else nein

/-- § 122 Abs 3 Satz 1 und 3: Gedeckt ist der Versicherungsfall der Mutterschaft am `vf` nach dem Ende `ende` der Pflichtversicherung
(Beginn `beginn`), wenn der Beginn der 32. Woche vorher in die Versicherung fällt, die Dauer reicht (oder in 36 Monaten zwölf Monate
Versicherung vorliegen) und die Beendigung unschädlich war. Zeiten der Arbeitsunfähigkeit und des Mutterschaftsbezugs rechnet man in
`beginn`–`ende` ein. `none`: mehr als 36 Monate in 36 gibt es nicht.
    @key 10008147/p122/abs3/satz1
    @key 10008147/p122/abs3/satz3 -/
def mutterschaft (beginn ende vf : Datum) (monateIn36 : Nat) (beendigung : Beendigung) (nichtWiederaufgenommenAus : Option Beendigung) :
    Option Wertung :=
  if 36 < monateIn36 then none
  else some (seit stichtag vf (alle [ofBool (ende.lt vf), ofBool (beginn.toTag + 224 ≤ vf.toTag && vf.toTag ≤ ende.toTag + 224),
    oder (mindestdauer beginn ende) (ofBool (decide (12 ≤ monateIn36))), ofBool (!schaedlich beendigung nichtWiederaufgenommenAus)]))

/-- Genau 224 Tage nach Ende: noch gedeckt; 225: nicht mehr. -/
theorem asvg_mutterschaft_32_wochen :
    mutterschaft ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 8, 12⟩ 12 .sonst none = some ja ∧
    mutterschaft ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 8, 13⟩ 12 .sonst none = some nein ∧
    mutterschaft ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ 12 .einvernehmlich none = some nein ∧
    mutterschaft ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ 37 .sonst none = none := by decide +kernel

/-- Kurze Versicherung: 91 Tage reichen, 90 Tage (nicht am Ersten) nicht; zwölf Monate in 36 ersetzen die Dauer. -/
theorem asvg_mutterschaft_mindestdauer :
    mindestdauer ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = ja ∧ mindestdauer ⟨2026, 1, 15⟩ ⟨2026, 4, 13⟩ = nein ∧
    mindestdauer ⟨2026, 1, 15⟩ ⟨2026, 4, 14⟩ = offen ∧ mindestdauer ⟨2026, 2, 1⟩ ⟨2026, 4, 30⟩ = ja ∧
    mutterschaft ⟨2026, 5, 1⟩ ⟨2026, 5, 31⟩ ⟨2026, 12, 15⟩ 12 .sonst none = some ja ∧
    mutterschaft ⟨2026, 5, 1⟩ ⟨2026, 5, 31⟩ ⟨2026, 12, 15⟩ 11 .sonst none = some nein := by decide +kernel

/-- § 122 Abs 3 Satz 4: Tritt nach dem Ende der Pflichtversicherung oder während des Mutterschaftsanspruchs eine Krankheit ein,
gebühren auch deren Leistungen. Ohne Anspruch aus der Mutterschaft nicht.
    @key 10008147/p122/abs3/satz4 -/
def krankheitZurMutterschaft (mutter : Wertung) (imZeitraum : Bool) : Wertung := und mutter (ofBool imZeitraum)

theorem asvg_krankheit_zur_mutterschaft (m : Wertung) :
    krankheitZurMutterschaft ja true = ja ∧ krankheitZurMutterschaft nein true = nein ∧ krankheitZurMutterschaft m false = nein := by
  cases m <;> decide

/-! ## Abs 3a: sechs Wochen nach dem Ende der Anspruchsberechtigung -/

/-- Art der Leistung nach Abs 3a. -/
inductive LeistungsartDreia where
  | krankheit
  | chirurgischOderKonservierendZahn
  | andere
  deriving DecidableEq, Repr

/-- § 122 Abs 3a: nach Pflichtversicherung oder Angehörigeneigenschaft, Erkrankung binnen 42 Tagen nach dem Ende der
Anspruchsberechtigung, ohne anderen Anspruch.
    @key 10008147/p122/abs3a -/
def gedecktDreia (ausPflichtOderAngehoerig : Bool) (ende vf : Datum) (andererAnspruch : Wertung) (art : LeistungsartDreia) :
    Wertung :=
  seit stichtag vf
    (if covidFrist (ende.plusTage 42) then offen
     else alle [ofBool ausPflichtOderAngehoerig, ofBool (art != .andere), ofBool (ende.lt vf && vf.le (ende.plusTage 42)),
       nicht andererAnspruch])

theorem asvg_dreia_grenzen :
    gedecktDreia true ⟨2026, 3, 31⟩ ⟨2026, 5, 12⟩ nein .krankheit = ja ∧
    gedecktDreia true ⟨2026, 3, 31⟩ ⟨2026, 5, 13⟩ nein .krankheit = nein ∧
    gedecktDreia true ⟨2026, 3, 31⟩ ⟨2026, 4, 1⟩ ja .krankheit = nein ∧
    gedecktDreia true ⟨2026, 3, 31⟩ ⟨2026, 4, 1⟩ nein .andere = nein ∧
    gedecktDreia false ⟨2026, 3, 31⟩ ⟨2026, 4, 1⟩ nein .krankheit = nein := by decide +kernel

/-! ## Abs 4: Zuverdienst, neue Versicherung, Ausland -/

/-- Die monatliche Grenze in Cent; nur für belegte Jahre. -/
def zuverdienstgrenze : Nat → Option Nat
  | 2026 => some 70874
  | 2027 => some 74134
  | _ => none

/-- § 122 Abs 4 Satz 1: Erwerbslos ist auch, wer bei Mehrfachversicherung oder selbständiger Tätigkeit nach dem Ausscheiden
höchstens die Grenze je Monat verdient.
    @key 10008147/p122/abs4/satz1
    @key 10008147/p122/abs4/satz2 -/
def erwerbslos (jahr einkommenCent : Nat) : Wertung :=
  match zuverdienstgrenze jahr with
  | some g => ofBool (decide (einkommenCent ≤ g))
  | none => offen

/-- Grenze: 708,74 € 2026 sind noch erwerbslos, ein Cent mehr nicht. -/
theorem asvg_zuverdienst_grenze :
    erwerbslos 2026 70874 = ja ∧ erwerbslos 2026 70875 = nein ∧ erwerbslos 2027 74134 = ja ∧ erwerbslos 2027 74135 = nein ∧
    erwerbslos 2025 0 = offen := by decide

/-- Wodurch eine neue Versicherung besteht. -/
inductive NeueVersicherung where
  | keine
  | selbstversicherung16
  | pensionOderRuhegenuss
  | kriegshinterbliebene
  | heeresHinterbliebene
  | andere
  deriving DecidableEq, Repr

/-- Welche Schutzfrist läuft. -/
inductive Grund where
  | abs2z2
  | abs3
  | abs3a
  deriving DecidableEq, Repr

/-- § 122 Abs 4 Satz 3 und 4: Die Leistungen enden mit neuer Versicherung oder Ausland; die in Satz 4 genannten Versicherungen
schaden bei Abs 2 Z 2 und Abs 3 nicht, bei Abs 3a sehr wohl (Satz 4 nennt ihn nicht).
    @key 10008147/p122/abs4/satz3
    @key 10008147/p122/abs4/satz4 -/
def entfaellt (grund : Grund) (neu : NeueVersicherung) (insAusland : Bool) : Bool :=
  insAusland || match neu with
    | .keine => false
    | .andere => true
    | _ => grund == .abs3a

/-- Schutz nach Abs 2 Z 2, Abs 3 oder Abs 3a mit den Ausschlüssen des Abs 4 Satz 3 und 4. -/
def mitAbs4 (gedeckt : Wertung) (grund : Grund) (neu : NeueVersicherung) (insAusland : Bool) : Wertung :=
  und gedeckt (ofBool (!entfaellt grund neu insAusland))

theorem asvg_mit_abs4 (w : Wertung) :
    mitAbs4 w .abs2z2 .keine false = w ∧ mitAbs4 ja .abs2z2 .andere false = nein ∧ mitAbs4 ja .abs3a .keine true = nein := by
  cases w <;> decide

theorem asvg_dreia_selbstversicherung_beendet (g : Grund) :
    (entfaellt g .selbstversicherung16 false = true ↔ g = .abs3a) ∧ entfaellt g .andere false = true ∧
    entfaellt g .keine true = true ∧ entfaellt g .keine false = false := by
  cases g <;> decide

/-! ## Weitere Grenzfälle -/

example : gedecktAbs1 ⟨2017, 1, 1⟩ ⟨2017, 8, 1⟩ ⟨2017, 7, 1⟩ = ja ∧ gedecktAbs1 ⟨2017, 1, 1⟩ ⟨2017, 8, 1⟩ ⟨2017, 6, 30⟩ = offen := by decide +kernel

/-- Endet die Versicherung am Samstag, 12. Dezember 2026, ist der Sonntag noch gedeckt. -/
example : gedecktAbs1 ⟨2026, 1, 1⟩ ⟨2026, 12, 12⟩ ⟨2026, 12, 13⟩ = ja := by decide +kernel

example : fristende ⟨true, 200, 100, ja, ⟨2026, 3, 31⟩, none, 10, 43⟩ = ⟨2026, 5, 23⟩ := by decide +kernel

example : covidFrist ⟨2020, 3, 22⟩ = true ∧ covidFrist ⟨2020, 3, 21⟩ = false ∧ covidFrist ⟨2020, 4, 30⟩ = true ∧
    covidFrist ⟨2020, 5, 1⟩ = false ∧ covidFrist ⟨2019, 4, 1⟩ = false ∧ covidFrist ⟨2021, 4, 1⟩ = false := by decide

example : gedecktZ2 ⟨true, 200, 100, ja, ⟨2020, 2, 28⟩, none, 0, 0⟩ ja ⟨2020, 3, 10⟩ = offen := by decide +kernel

example : mindestdauer ⟨2026, 5, 1⟩ ⟨2026, 4, 1⟩ = nein ∧
    mutterschaft ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 8, 12⟩ 0 .sonst none = some ja ∧
    mutterschaft ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ 36 .sonst none = some ja ∧
    mutterschaft ⟨2026, 1, 1⟩ ⟨2026, 2, 10⟩ ⟨2026, 8, 13⟩ 12 .sonst none = some ja ∧
    mutterschaft ⟨2026, 1, 1⟩ ⟨2026, 2, 10⟩ ⟨2026, 8, 12⟩ 12 .sonst none = some nein := by decide +kernel

/-- Abs 3a und COVID-19: offen nur, wenn der letzte Tag in die Hemmungszeit fällt. -/
example : gedecktDreia true ⟨2020, 3, 20⟩ ⟨2020, 4, 1⟩ nein .krankheit = ja ∧
    gedecktDreia true ⟨2020, 2, 8⟩ ⟨2020, 3, 1⟩ nein .krankheit = ja ∧
    gedecktDreia true ⟨2020, 3, 1⟩ ⟨2020, 3, 10⟩ nein .krankheit = offen := by decide +kernel

end AustrianLawLean.ASVG.Schutzfrist122
