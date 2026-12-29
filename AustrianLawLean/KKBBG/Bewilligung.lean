import AustrianLawLean.Grundlagen.Fristende

/-!
# K-KBBG: Trägerin, Bewilligung, Änderungen und Auflassung (§§ 4 und 6 bis 9)

Kärntner Kinderbildungs- und -betreuungsgesetz, Wortlaut aus dem RIS, Fassung vom 29. Dezember 2026 (Gesetzesnummer
20000229), CC BY 4.0.

§ 4 Abs 1, `LKT40011263`: „Die Trägerin einer Kinderbildungs- und -betreuungseinrichtung muss österreichische
Staatsbürgerin oder österreichischen Staatsbürgern gleichgestellt sein; juristische Personen müssen einen Sitz im Inland
haben oder einer juristischen Person mit Sitz im Inland gleichgestellt sein.“

§ 6 Abs 1 bis 3, `LKT40021368`: „Der Betrieb einer Kinderbildungs- und -betreuungseinrichtung bedarf der Bewilligung der
Landesregierung.“ „Die Trägerin der Kinderbildungs- und -betreuungseinrichtung hat vier Monate vor Aufnahme des Betriebes die
Bewilligung bei der Landesregierung zu beantragen.“ „Die Entscheidung der Landesregierung über die Aufnahme oder Versagung
des Betriebes hat innerhalb von drei Monaten ab Einlangen des Antrages zu erfolgen.“

§ 6 Abs 6, `LKT40021368`, letzter Satz (seit 1. September 2026): „Eine zweimalige Verlängerung der Befristung um jeweils drei
Jahre ist bei Vorliegen der Voraussetzungen zulässig.“

§ 7 Abs 2, `LKT40013109`: „Die Aufnahme des Betriebes ist zu untersagen, wenn die Kinderbildungs- und
-betreuungseinrichtungen die Voraussetzungen der §§ 4 und 5 sowie 10 bis 14 nicht erfüllt.“

§ 8 Abs 1 Satz 1, `LKT40011267`: „Bauliche Änderungen, räumliche Umgestaltungen oder sonstige Änderungen, die eine
Abweichung von den für die Bewilligung maßgeblichen Voraussetzungen bewirken, sind der Landesregierung vier Monate vor der
beabsichtigten Durchführung anzuzeigen.“

§ 8 Abs 4 Satz 1: „Äußert sich die Landesregierung binnen der in Abs. 2 genannten Frist nicht oder wird die Änderung gemäß
Abs. 3 genehmigt, ist ein von der Betriebsbewilligung gemäß § 6 abweichender Betrieb zulässig.“

§ 9, `LKT40011268`: „Die Auflassung einer Kinderbildungs- und -betreuungseinrichtung ist der Landesregierung vier Wochen
vorher schriftlich bekanntzugeben.“

Fassung: § 4 (`LKT40011263`), § 6 (`LKT40021368`), § 7 (`LKT40013109`), § 8 (`LKT40011267`), § 9 (`LKT40011268`);
Gesetzesnummer 20000229.

## Geltungsbeginn

Das Modell antwortet für Stichtage ab dem 1. September 2024 (`none` davor). § 6 wurde mit 1. September 2026 geändert
(Verlängerung der Befristung nach Abs 6); davor nannte der Text keine Verlängerung (`offen`). Die Höchstzahl der Kinder nach
§ 6 Abs 5 führt `KKBBG.GruppenAusnahmen`.

## Rechtsprechung

Suchen im RIS am 29. Dezember 2026 (Justiz nach Norm K-KBBG §§ 6 und 8; Justiz, VwGH, VfGH, LVwG nach den Wörtern ‚K-KBBG‘ und ‚K-KBG‘, dem früheren Kurztitel,)
ergaben keine Entscheidung zu diesem Gesetz.

## Lesart

* **Vier Monate und vier Wochen ‚vorher‘.** Rückwärts berechnet: vier Monate vor dem 1. Jänner ist der 1. September (fehlt der
  Tag im Zielmonat, der letzte Tag des Monats). Fällt der so berechnete Tag auf einen freien Tag, ist eine Einbringung
  zwischen dem vorangehenden Werktag und diesem Tag `offen`. Der Text nennt für eine verspätete Einbringung keine Folge.
* **Fristenunterbrechung 2020** (2. COVID-19-JuBG und COVID-19-VwBG): nicht modelliert; das Modell antwortet erst ab September
  2024.
* **Drei Monate nach § 8 Abs 2.** Ende am gleich bezeichneten Tag des dritten Monats (§ 32 Abs 2 AVG), bei freiem Tag bis
  zum nächsten Werktag `offen`. Eine Reaktion nach Ablauf wirkt nach dem Wortlaut nicht mehr als Untersagung; was sie als
  Bescheid bewirkt, ist `offen`.
* **§ 8 Abs 4 Satz 2 (Kärntner Dienstleistungsgesetz sinngemäß).** K-DLG § 9 Abs 3 (`LKT40007287`): „Die in Abs. 2 geregelte
  Frist beginnt erst mit rechtzeitigem Einlangen eines mängelfreien Antrages.“ Nach § 9 Abs 2 kann die Behörde die Frist einmal
  angemessen verlängern. § 8 K-DLG (`LKT40015076`) betrifft die Vorlage von Dokumenten. Sinngemäß angewendet: Die Frist läuft ab
  dem Einlangen nur, wenn die Anzeige rechtzeitig (vier Monate vor der Durchführung, § 8 Abs 1) und mängelfrei eingelangt und die
  Frist nicht verlängert wurde. Das ist eine Eingabe (`fristUnveraendert`); nur bei `ja` wirkt das Schweigen.
* **§ 7 Abs 2 ‚§§ 10 bis 14‘.** Gelesen samt §§ 14a und 14b.
* **§ 6 Abs 3.** Der Ablauf der drei Monate ohne Entscheidung ersetzt die Bewilligung nicht; anders als § 8 Abs 4 sagt § 6 das
  nicht.

## Befunde

* **Schweigen zählt bei Änderungen, nicht bei der Bewilligung** (`schweigen_bei_aenderung`, `ohne_bewilligung_kein_betrieb`), und
  auch dort nur, wenn die Frist unverändert lief (`schweigen_braucht_unveraenderte_frist`).
* **Befristung nach § 6 Abs 6 höchstens neun Jahre seit September 2026** (`befristung_hoechstens_neun`).

## Nicht modelliert

* § 57 Abs 1 lit a, b und g (Strafen) und der Geltungsbereich nach § 1 Abs 3; die Funktionen setzen eine Einrichtung voraus, für
  die die Abschnitte gelten.

* Sonderformen (§ 17a, eigene Bewilligung mit Abweichungen von §§ 5, 10 und 11 Abs 2), Kleingruppen (§ 51a, eigene
  Bewilligung) und Tagesmütter und Tagesväter (§ 45; § 49 wendet §§ 4 und 9 sinngemäß an).
* Die Verordnung nach § 5 Abs 4 und die Anforderungen an Gebäude (§ 5).
* §§ 8 und 9 des Kärntner Dienstleistungsgesetzes (§ 8 Abs 4 Satz 2) werden nicht gerechnet; ob die Frist ab dem Einlangen
  lief, ist Eingabe.
* Die Auflagen nach § 6 Abs 4, die Entscheidungsfrist des § 6 Abs 3 (ohne eigene Rechtsfolge) und § 8 Abs 1 Satz 2 (Angabe,
  ob der Betrieb aufrechterhalten werden soll).
* Die Antragsunterlagen nach § 7 Abs 1 lit a bis e nur als Vollständigkeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 und 6 bis 9 K-KBBG (Kärnten): Trägerin, Bewilligung, Befristung, Änderungen, Auflassung | `schweigen_bei_aenderung`, `ohne_bewilligung_kein_betrieb`, `befristung_hoechstens_neun`

namespace AustrianLawLean.KKBBG.Bewilligung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion argKalender rechtzeitigMitOderOhneVerschiebung)

/-- Ab diesem Stichtag antwortet das Modell. -/
def modellBeginn : Datum := ⟨2024, 9, 1⟩

/-- Inkrafttreten der LGBl. Nr. 54/2026. -/
def novelle2026 : Datum := ⟨2026, 9, 1⟩

/-! ## Die Trägerin (§ 4) -/

/-- Wer Trägerin ist. -/
inductive Traegerin where
  /-- `oesterreichischOderGleichgestellt` (§ 4 Abs 1 und 3); `verlaesslich` (Abs 2). -/
  | natuerlich (oesterreichischOderGleichgestellt verlaesslich : Wertung)
  /-- `sitzOderGleichgestellt` (Abs 1 und 3); `massgeblichePersonVerlaesslich` (Abs 2 Satz 2). -/
  | juristisch (sitzOderGleichgestellt massgeblichePersonVerlaesslich : Wertung)

/-- § 4: Sind die Voraussetzungen der Trägerin erfüllt? -/
def traegerinGeeignet : Traegerin → Wertung
  | .natuerlich a v => und a v
  | .juristisch s v => und s v

/-! ## Antrag und Voraussetzungen (§§ 6 und 7) -/

/-- Der gleich bezeichnete Tag `n` Monate früher; fehlt er, der letzte Tag des Monats. -/
def monateVorher (d : Datum) (n : Nat) : Datum :=
  let m0 := d.jahr * 12 + (d.monat - 1) - n
  let j := m0 / 12
  let m := m0 % 12 + 1
  ⟨j, m, min d.tag (AustrianLawLean.Grundlagen.Datum.tageImMonat j m)⟩

/-- Eine zurückberechnete Frist gegenüber der Behörde: `ja` bis zum vorangehenden Werktag, `nein` nach dem rechnerischen Tag,
dazwischen `offen`. Liegt der letzte Tag vor dem Geltungsbeginn des Modells, `offen`. -/
def vorher (letzterTag einbringung : Datum) : Wertung :=
  if decide (letzterTag.jahr < 2000) || Datum.lt letzterTag modellBeginn then .offen
  else ((Fristfunktion.rueckwaertsBehoerde).ende (argKalender .offen) letzterTag.toTag).rechtzeitig einbringung.toTag

/-- § 6 Abs 2: Ist der Antrag vier Monate vor der Aufnahme des Betriebes eingebracht? Liegt der Fristtag vor dem Geltungsbeginn des
Modells, `offen`, auch wenn der Antrag erst nach der Aufnahme kam. -/
def antragRechtzeitig (antrag aufnahme : Datum) : Wertung := vorher (monateVorher aufnahme 4) antrag

/-- § 7 Abs 1: die Beilagen des Antrags (lit a bis e) und der besondere Zweck. -/
structure Antrag where
  zweck : Bool
  plaene : Bool
  betriebskonzept : Bool
  personalkonzept : Bool
  aerztlicheBetreuung : Bool
  kinderzahlen : Bool

/-- § 7 Abs 1: Ist der Antrag vollständig? Was bei Fehlen geschieht, sagt die Bestimmung nicht (§ 13 Abs 3 AVG). -/
def antragVollstaendig (a : Antrag) : Bool :=
  a.zweck && a.plaene && a.betriebskonzept && a.personalkonzept && a.aerztlicheBetreuung && a.kinderzahlen

/-- § 7 Abs 2: Verlangt Abs 2 die Untersagung der Aufnahme? `traegerin` (§ 4), `gebaeude` (§ 5), `uebrige` (§§ 10 bis 14,
gelesen samt §§ 14a und 14b). `nein` heißt nur, dass Abs 2 sie nicht verlangt, nicht dass bewilligt werden muss. -/
def aufnahmeUntersagen (traegerin gebaeude uebrige : Wertung) : Wertung := nicht (und traegerin (und gebaeude uebrige))

/-- § 6 Abs 1: Steht eine Bewilligung dem Betrieb zur Seite? Ohne Bewilligung, nach Ablauf einer Befristung (§ 6 Abs 5 und 6)
oder bei Sperre (§ 19) nicht. Andere Verbote sind nicht geprüft. -/
def betriebZulaessig (stichtag : Datum) (bewilligt befristungAbgelaufen gesperrt : Bool) : Option Wertung :=
  if Datum.lt stichtag modellBeginn then none else some (ofBool (bewilligt && !befristungAbgelaufen && !gesperrt))

/-! ## Befristung (§ 6 Abs 5 und 6) -/

/-- Die Lage von Gebäude und Liegenschaften. -/
structure Lage where
  /-- § 6 Abs 5: Die Größe erfordert eine Verringerung der Kinderzahl. -/
  groesseErfordertVerringerung : Wertung
  /-- Die Vorgaben nach § 5 sind eingehalten. -/
  entsprichtParagraf5 : Wertung
  /-- Die Verordnung nach § 5 Abs 4 ist eingehalten. -/
  entsprichtVerordnung : Wertung
  /-- Die Einhaltung ist innerhalb der Befristung absehbar. -/
  einhaltungAbsehbar : Wertung

/-- § 6 Abs 5: Ist die Bewilligung zwingend auf höchstens drei Jahre zu befristen? -/
def befristungZwingend (l : Lage) : Wertung := l.groesseErfordertVerringerung

/-- § 6 Abs 6: Darf (nicht: muss) die Bewilligung aus diesem Grund befristet werden? -/
def befristungNachAbs6 (l : Lage) : Wertung :=
  und l.entsprichtParagraf5 (und (nicht l.entsprichtVerordnung)
    (und l.einhaltungAbsehbar (nicht l.groesseErfordertVerringerung)))

/-- § 6 Abs 6: höchste Gesamtdauer der Befristung in Jahren, die der Text nennt: drei, seit September 2026 mit zwei
Verlängerungen neun. Ob vor September 2026 verlängert werden durfte, ist nicht geregelt (`verlaengerungZulaessig`). -/
def befristungHoechstensJahre (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag modellBeginn then none else if Datum.lt stichtag novelle2026 then some 3 else some (3 + 2 * 3)

/-- § 6 Abs 6 letzter Satz: Ist eine `nummer`-te Verlängerung um drei Jahre zulässig? -/
def verlaengerungZulaessig (stichtag : Datum) (nummer : Nat) (voraussetzungen : Wertung) : Option Wertung :=
  if Datum.lt stichtag modellBeginn then none
  else if Datum.lt stichtag novelle2026 then some .offen
  else some (und (ofBool (decide (1 ≤ nummer) && decide (nummer ≤ 2))) voraussetzungen)

/-! ## Änderungen (§ 8) -/

/-- Was die Landesregierung zur Anzeige getan hat. -/
inductive Reaktion where
  | keine
  | untersagt (am : Datum)
  /-- § 8 Abs 3. `nebenbestimmungenEingehalten`: Auflagen, Befristung und Bedingung der Genehmigung sind gewahrt. -/
  | genehmigt (am : Datum) (nebenbestimmungenEingehalten : Wertung)
  /-- Eine Äußerung, die weder untersagt noch genehmigt (etwa Bedenken). -/
  | sonstigeAeusserung (am : Datum)

/-- § 8 Abs 2: letzter Tag der Frist (drei Monate ab Einlangen) und ob die Reaktion rechtzeitig war. -/
def binnenFrist (anzeige am : Datum) : Wertung := rechtzeitigMitOderOhneVerschiebung (anzeige.plusMonate 3) am

/-- § 8 Abs 4: Ist am Tag `heute` ein von der Bewilligung abweichender Betrieb zulässig? `anzeige`: Tag des Einlangens. Ohne
Anzeige nicht; nach Ablauf der Frist ohne Äußerung ja; während der Frist nur mit Genehmigung. Eine Reaktion, die am Tag
`heute` noch nicht ergangen ist, zählt nicht. Eine Äußerung binnen der Frist, die weder untersagt noch genehmigt, schließt
das Schweigen aus; was dann gilt, sagt der Text nicht (`offen`). `fristUnveraendert` (§ 8 Abs 4 Satz 2, § 9 Abs 2 und 3 des Kärntner
Dienstleistungsgesetzes sinngemäß): Die Anzeige ist rechtzeitig und mängelfrei eingelangt und die Frist wurde nicht verlängert. Nur bei `ja` trägt das Schweigen nach drei Monaten, sonst bleibt es `offen`. -/
def abweichenderBetrieb (stichtag : Datum) (anzeige : Option Datum) (fristUnveraendert : Wertung) (reaktion : Reaktion)
    (heute : Datum) : Option Wertung :=
  if Datum.lt stichtag modellBeginn then none
  else match anzeige with
    | none => some .nein
    | some a =>
      let abgelaufen := nicht (binnenFrist a heute)
      let schweigen := if abgelaufen = .ja ∧ fristUnveraendert ≠ .ja then .offen else abgelaufen
      match reaktion with
      | .keine => some schweigen
      | .genehmigt am eingehalten =>
        some (if Datum.lt heute am then schweigen else if binnenFrist a am = .ja then eingehalten
          else if abgelaufen = .ja ∧ eingehalten = .ja then .ja else .offen)
      | .untersagt am =>
        some (if Datum.lt heute am then schweigen else if binnenFrist a am = .ja then .nein else .offen)
      | .sonstigeAeusserung am =>
        some (if Datum.lt heute am then schweigen else if binnenFrist a am = .ja then .offen else schweigen)

/-- § 8 Abs 1: Ist die Anzeige vier Monate vor der Durchführung eingebracht? -/
def anzeigeRechtzeitig (anzeige durchfuehrung : Datum) : Wertung := vorher (monateVorher durchfuehrung 4) anzeige

/-- § 8 Abs 2: die Gründe, aus denen die Landesregierung untersagen darf (ohne Frist und ohne die Genehmigung unter Auflagen
nach Abs 3): `wenn` Sicherheit oder Wohl gefährdet ist oder pädagogische oder hygienische Erfordernisse es
verlangen. -/
def untersagungZulaessig (gefaehrdet erfordernis : Wertung) : Wertung := oder gefaehrdet erfordernis

/-! ## Auflassung (§ 9) -/

/-- § 9: Ist die Auflassung vier Wochen vorher schriftlich bekanntgegeben? Ohne Schriftform `nein`. -/
def auflassungBekanntgegeben (bekanntgabe auflassung : Datum) (schriftlich : Bool) : Wertung :=
  und (ofBool schriftlich) (vorher (Datum.ofTag (auflassung.toTag - 28)) bekanntgabe)

/-! ## Sätze -/

/-- § 8 Abs 4: Äußert sich die Landesregierung nicht und ist die unverändert gelaufene Frist abgelaufen, ist der abweichende
Betrieb zulässig. -/
theorem schweigen_bei_aenderung (stichtag anzeige heute : Datum) (h : Datum.lt stichtag modellBeginn = false)
    (hf : binnenFrist anzeige heute = .nein) :
    abweichenderBetrieb stichtag (some anzeige) .ja .keine heute = some .ja := by
  simp [abweichenderBetrieb, h, hf, Wertung.nicht]

/-- § 8 Abs 4 Satz 2: Steht nicht fest, dass die Frist unverändert lief, macht das bloße Schweigen den abweichenden Betrieb an
keinem Tag zulässig. -/
theorem schweigen_braucht_unveraenderte_frist (stichtag anzeige heute : Datum) (fristUnveraendert : Wertung)
    (h : fristUnveraendert ≠ .ja) :
    abweichenderBetrieb stichtag (some anzeige) fristUnveraendert .keine heute ≠ some .ja := by
  unfold abweichenderBetrieb
  cases hb : binnenFrist anzeige heute <;> cases hs : Datum.lt stichtag modellBeginn <;> simp [hb, h, Wertung.nicht]

/-- § 6 Abs 1: Ohne Bewilligung ist der Betrieb nicht zulässig. Anders als § 8 Abs 4 nennt § 6 keine Folge des Schweigens,
und das Modell hat keinen Weg, auf dem der Zeitablauf die Bewilligung ersetzt. Ob bewilligt ist, ist Eingabe (ausgewiesen). -/
theorem ohne_bewilligung_kein_betrieb (stichtag : Datum) (abgelaufen gesperrt : Bool)
    (h : Datum.lt stichtag modellBeginn = false) : betriebZulaessig stichtag false abgelaufen gesperrt = some .nein := by
  simp [betriebZulaessig, h, Wertung.ofBool]

/-- § 6 Abs 6: drei Jahre und zwei Verlängerungen um je drei, höchstens neun. -/
theorem befristung_hoechstens_neun :
    befristungHoechstensJahre ⟨2026, 9, 1⟩ = some 9 ∧ befristungHoechstensJahre ⟨2026, 8, 31⟩ = some 3 ∧
      befristungHoechstensJahre ⟨2024, 8, 31⟩ = none ∧
      verlaengerungZulaessig ⟨2027, 1, 1⟩ 2 .ja = some .ja ∧ verlaengerungZulaessig ⟨2027, 1, 1⟩ 3 .ja = some .nein := by
  decide

/-- Ohne Anzeige ist der abweichende Betrieb nie zulässig. -/
theorem ohne_anzeige (stichtag heute : Datum) (f : Wertung) (r : Reaktion) (h : Datum.lt stichtag modellBeginn = false) :
    abweichenderBetrieb stichtag none f r heute = some .nein := by
  simp [abweichenderBetrieb, h]

/-! ## Beispiele -/

example : traegerinGeeignet (.natuerlich .ja .ja) = .ja ∧ traegerinGeeignet (.natuerlich .ja .nein) = .nein ∧
    traegerinGeeignet (.juristisch .offen .ja) = .offen ∧ traegerinGeeignet (.juristisch .nein .offen) = .nein := by decide

/-- Aufnahme am Freitag, 1. Jänner 2027: Der Antrag muss am Dienstag, 1. September 2026, eingebracht sein. -/
example : antragRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧ antragRechtzeitig ⟨2026, 9, 2⟩ ⟨2027, 1, 1⟩ = .nein := by
  decide +kernel

/-- Aufnahme am 1. März 2027: Der 1. November 2026 ist ein Sonntag (und Allerheiligen); Samstag, 31. Oktober, ist frei, also
ist Freitag, 30. Oktober, der vorangehende Werktag. -/
example : antragRechtzeitig ⟨2026, 10, 30⟩ ⟨2027, 3, 1⟩ = .ja ∧ antragRechtzeitig ⟨2026, 11, 1⟩ ⟨2027, 3, 1⟩ = .offen ∧
    antragRechtzeitig ⟨2026, 11, 2⟩ ⟨2027, 3, 1⟩ = .nein := by decide +kernel

example : monateVorher ⟨2027, 6, 30⟩ 4 = ⟨2027, 2, 28⟩ ∧ monateVorher ⟨2028, 6, 30⟩ 4 = ⟨2028, 2, 29⟩ ∧
    monateVorher ⟨2027, 3, 15⟩ 4 = ⟨2026, 11, 15⟩ := by decide

example : antragVollstaendig ⟨true, true, true, true, true, true⟩ = true ∧
    antragVollstaendig ⟨true, true, true, true, false, true⟩ = false := by decide

example : aufnahmeUntersagen .ja .ja .ja = .nein ∧ aufnahmeUntersagen .ja .nein .ja = .ja ∧
    aufnahmeUntersagen .ja .ja .offen = .offen := by decide

example : betriebZulaessig ⟨2027, 1, 1⟩ true false false = some .ja ∧
    betriebZulaessig ⟨2027, 1, 1⟩ true true false = some .nein ∧ betriebZulaessig ⟨2027, 1, 1⟩ true false true = some .nein ∧
    betriebZulaessig ⟨2024, 8, 31⟩ true false false = none := by decide

/-- Gebäude nach § 5, Verordnung noch nicht: Befristung zulässig; mit Verringerung der Kinderzahl nach Abs 5 nicht nach Abs 6,
sondern zwingend. -/
example : befristungNachAbs6 ⟨.nein, .ja, .nein, .ja⟩ = .ja ∧ befristungNachAbs6 ⟨.ja, .ja, .nein, .ja⟩ = .nein ∧
    befristungNachAbs6 ⟨.nein, .ja, .ja, .ja⟩ = .nein ∧ befristungNachAbs6 ⟨.nein, .ja, .nein, .offen⟩ = .offen ∧
    befristungZwingend ⟨.ja, .ja, .nein, .ja⟩ = .ja := by decide

example : verlaengerungZulaessig ⟨2026, 8, 31⟩ 1 .ja = some .offen ∧ verlaengerungZulaessig ⟨2026, 9, 1⟩ 1 .ja = some .ja ∧
    verlaengerungZulaessig ⟨2025, 1, 1⟩ 1 .ja = some .offen ∧ verlaengerungZulaessig ⟨2027, 1, 1⟩ 1 .nein = some .nein ∧
    verlaengerungZulaessig ⟨2024, 1, 1⟩ 1 .ja = none ∧ verlaengerungZulaessig ⟨2027, 1, 1⟩ 0 .ja = some .nein := by decide

/-- Anzeige am Montag, 8. Februar 2027; die drei Monate enden am Samstag, 8. Mai 2027, verschoben bis Montag, 10. Mai. -/
example : abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .ja .keine ⟨2027, 5, 8⟩ = some .nein ∧
    abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .ja .keine ⟨2027, 5, 10⟩ = some .offen ∧
    abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .ja .keine ⟨2027, 5, 11⟩ = some .ja := by decide +kernel

/-- Frist vielleicht oder sicher verändert: vor Ablauf der drei Monate `nein`, danach `offen`; eine Genehmigung mit
eingehaltenen Nebenbestimmungen trägt auch dann. -/
example : abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .offen .keine ⟨2027, 5, 8⟩ = some .nein ∧
    abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .offen .keine ⟨2027, 5, 11⟩ = some .offen ∧
    abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .nein .keine ⟨2027, 5, 11⟩ = some .offen ∧
    abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .nein (.sonstigeAeusserung ⟨2027, 6, 1⟩) ⟨2027, 6, 2⟩ = some .offen ∧
    abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .offen (.genehmigt ⟨2027, 6, 1⟩ .ja) ⟨2027, 6, 2⟩ = some .ja := by
  decide +kernel

example : abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .ja (.genehmigt ⟨2027, 3, 1⟩ .ja) ⟨2027, 3, 2⟩ = some .ja ∧
    abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .ja (.genehmigt ⟨2027, 3, 1⟩ .ja) ⟨2027, 2, 9⟩ = some .nein ∧
    abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .ja (.genehmigt ⟨2027, 3, 1⟩ .nein) ⟨2027, 3, 2⟩ = some .nein ∧
    abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .ja (.genehmigt ⟨2027, 3, 1⟩ .offen) ⟨2027, 3, 2⟩ = some .offen ∧
    abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .ja (.sonstigeAeusserung ⟨2027, 3, 1⟩) ⟨2027, 6, 1⟩ = some .offen ∧
    abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .ja (.sonstigeAeusserung ⟨2027, 6, 1⟩) ⟨2027, 6, 2⟩ = some .ja ∧
    abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .ja (.untersagt ⟨2027, 3, 1⟩) ⟨2027, 6, 1⟩ = some .nein ∧
    abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .ja (.untersagt ⟨2027, 6, 1⟩) ⟨2027, 6, 2⟩ = some .offen ∧
    abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .ja (.genehmigt ⟨2027, 6, 1⟩ .ja) ⟨2027, 6, 2⟩ = some .ja ∧
    abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .ja (.genehmigt ⟨2027, 6, 1⟩ .nein) ⟨2027, 6, 2⟩ = some .offen ∧
    abweichenderBetrieb ⟨2024, 1, 1⟩ (some ⟨2027, 2, 8⟩) .ja .keine ⟨2027, 6, 2⟩ = none := by decide +kernel

example : untersagungZulaessig .ja .nein = .ja ∧ untersagungZulaessig .nein .nein = .nein ∧
    untersagungZulaessig .nein .offen = .offen := by decide

example : anzeigeRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧ anzeigeRechtzeitig ⟨2026, 9, 2⟩ ⟨2027, 1, 1⟩ = .nein := by
  decide +kernel

/-- Auflassung am Donnerstag, 1. April 2027: vier Wochen davor ist Donnerstag, 4. März. -/
example : auflassungBekanntgegeben ⟨2027, 3, 4⟩ ⟨2027, 4, 1⟩ true = .ja ∧
    auflassungBekanntgegeben ⟨2027, 3, 5⟩ ⟨2027, 4, 1⟩ true = .nein ∧
    auflassungBekanntgegeben ⟨2027, 3, 4⟩ ⟨2027, 4, 1⟩ false = .nein := by decide +kernel

end AustrianLawLean.KKBBG.Bewilligung
