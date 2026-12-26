import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Mindestsicherung: Kostentragung der Gemeinden, Beirat, Vereinbarungen und Löschfristen (§§ 21, 40, 41, 50 Abs 10 MSG Tir)

Fassung: RIS, Stand 26. Dezember 2026, CC BY 4.0. Mindestsicherungsgesetz, Tiroler (Gesetzesnummer 20000455).
Dokumentnummern: § 21 `LTI40054555` (ab 1. Juli 2026, außer Kraft mit Ablauf des 31. Dezember 2028 nach § 53 Abs 4, `LTI40050171`),
§ 40 `LTI40049853` (ab 1. Jänner 2024), § 41 `LTI40039858` (ab 1. Juli 2017), § 50 `LTI40054559` (ab 1. Juli 2026).

Zitate (wörtlich, Auszüge):
* **§ 21 Abs 5:** „Die Gemeinden haben weiters dem Land Tirol jährlich 35 v. H. der von diesem nach Abs. 3 zu tragenden Kosten,
  ausgenommen die Kosten aufgrund von Vereinbarungen nach § 41 Abs. 2, zu ersetzen“; lit c „39 v. H. des Aufkommens der
  Kommunalsteuer“; lit e „der Hälfte des Vorausanteiles nach § 13 Abs. 6 des Finanzausgleichsgesetzes 2024 sowie der Hälfte des
  Nächtigungsanteiles nach § 13 Abs. 8 des Finanzausgleichsgesetzes 2024, jeweils des zweitvorangegangenen Jahres“. Lit a und b:
  Grundsteuer „unter Zugrundelegung eines Hebesatzes von 360 v. H.“
* **§ 21 Abs 7:** „Die Gemeinden haben an das Land Tirol viermal jährlich Vorschüsse in der Höhe bis zu je einem Viertel des zu
  erwartenden Beitragsanteiles gegen nachträgliche Verrechnung zu entrichten.“
* **§ 21 Abs 8:** „Die Gemeinden können innerhalb von vier Wochen nach der Zustellung dieser Mitteilung bei der Landesregierung
  schriftlich die bescheidmäßige Festsetzung der Vorschüsse bzw. des jährlichen Beitrages beantragen. Wird ein solcher Antrag nicht
  gestellt, so gilt die Mitteilung der Landesregierung als vollstreckbarer Rückstandsausweis.“
* **§ 21 Abs 9:** „Für Vorschüsse bzw. jährliche Beiträge, die nicht spätestens fünf Tage nach Ablauf des Tages des
  Fälligkeitszeitpunktes (Abs. 8) geleistet werden, ist ein Säumniszuschlag in der Höhe von 4 v. H. der aushaftenden Vorschüsse bzw.
  der aushaftenden jährlichen Beiträge zu entrichten. In den Lauf der fünftägigen Frist sind Samstage, Sonntage, gesetzliche
  Feiertage, der Karfreitag und der 24. Dezember nicht einzurechnen.“
* **§ 21 Abs 10:** „Der Antrag ist vor dem Fälligkeitszeitpunkt des jeweiligen Vorschusses bzw. jährlichen Beitrages einzubringen.“
* **§ 21 Abs 11:** „Sie erlischt, wenn auch nur ein Termin nicht eingehalten wird (Terminverlust). Im Fall des Terminverlusts werden
  jene vom Bescheid erfassten Vorschüsse bzw. jährliche Beiträge, welche zu diesem Zeitpunkt offen sind, am zweitfolgenden
  Monatsersten fällig. Im Fall einer Stundung bzw. einer Ratenzahlung sind jährliche Zinsen in der Höhe von 4 v. H. der vom Bescheid
  erfassten Vorschüsse bzw. jährlichen Beiträge zu entrichten.“
* **§ 40 Abs 7:** „Die Landesregierung hat die Bestellung zu widerrufen, wenn ein Mitglied oder Ersatzmitglied drei aufeinander
  folgenden Sitzungen unentschuldigt ferngeblieben ist.“
* **§ 40 Abs 10:** „Der Mindestsicherungsbeirat ist beschlussfähig, wenn alle Mitglieder ordnungsgemäß eingeladen wurden und der
  Vorsitzende oder einer seiner Stellvertreter und mindestens die Hälfte der Mitglieder anwesend sind. Zu einem Beschluss ist die
  Mehrheit der Stimmen der Anwesenden erforderlich. Stimmenthaltung gilt als Ablehnung. Bei Stimmengleichheit gilt die Anschauung als
  zum Beschluss erhoben, für die der Vorsitzende stimmt.“
* **§ 41 Abs 2:** „Solche Vereinbarungen sind zu befristen.“
* **§ 50 Abs 10:** „Personenbezogene Daten nach Abs. 4 lit. a bis h sind längstens sieben Jahre nach dem Ende der Gewährung von
  Leistungen der Mindestsicherung zu löschen, soweit sie nicht in anhängigen Verfahren weiter benötigt werden.“

## Geltungsbeginn

Die Funktionen mit Datum sagen vor dem Beginn der modellierten Fassung `none` (`loeschungSpaetestens` rechnet nur das Datum);
die Funktionen zu § 21 auch nach dem
31. Dezember 2028. Die frühere Fassung des § 21 (bis 30. Juni 2026) wurde gelesen: Sie unterschied in Abs 6 die Personen nach
§ 3 Abs 2 lit e statt der Asylberechtigten. Die übrigen früheren Fassungen sind nicht gelesen. Die Novelle LGBl. Nr. 38/2026 enthält
keine Übergangsbestimmung (`TMSG.Bemessung`).

Lesarten und Annahmen:
* Beträge in ganzen Cent; Prozentanteile werden abgerundet.
* § 21 Abs 9: ‚fünf Tage nach Ablauf des Tages der Fälligkeit‘ unter Auslassung der freien Tage: letzter rechtzeitiger Tag ist der
  fünfte Werktag nach dem Fälligkeitstag. Der Säumniszuschlag ist ein einmaliger Satz von 4 v. H. (nicht je Jahr).
* § 21 Abs 8: die vier Wochen enden nach der Regel des § 33 Abs 2 AVG (Parameter `Fristende.Regel`), Beginn mit der Zustellung.
* § 21 Abs 10: „vor dem Fälligkeitszeitpunkt“: am Fälligkeitstag selbst ist es offen (der Zeitpunkt kann eine Uhrzeit sein).
* § 40 Abs 10: „die Mehrheit der Stimmen der Anwesenden“: mehr als die Hälfte; Enthaltungen zählen als Nein. Bei der
  Beschlussfähigkeit zählt der Vorsitzende bei der Hälfte mit, weil er nach Abs 3 lit a und Abs 6 selbst Mitglied ist. Abgebildet ist
  die Abstimmung in einer Sitzung, nicht der Umlaufweg (Abs 11).
* § 40 Abs 3 lit a: Fünfzehn Mitglieder ergeben sich, wenn für Mindestsicherung, Landesfinanzen und Gemeinden drei verschiedene
  Mitglieder der Landesregierung zuständig sind (Annahme; liegen Angelegenheiten in einer Hand, sind es weniger).
* § 21 Abs 8 und 10: Gerechnet nach dem AVG zählt der Postlauf nicht in die Frist (§ 33 Abs 3 AVG). Als Tag des Antrags nach Abs 8
  ist daher der Tag der Übergabe an den Zustelldienst bzw. der elektronischen Versendung zu übergeben, bei persönlicher Abgabe der
  Tag der Abgabe. Ob das auch für „vor dem Fälligkeitszeitpunkt … einzubringen“ (Abs 10) gilt, ist offen.
* § 21 Abs 5: `landeskosten` sind die Kosten nach Abs 3 **ohne** die Kosten für Asylberechtigte (Abs 6, eigener Beitrag) und ohne die
  Hilfe nach § 14a (Abs 12, trägt das Land) (Lesart).

## Rechtsprechung

Abgefragt am 26. 12. 2026 (RIS), Norm `MSG Tir` mit §, beim `Vwgh` (nur Rechtssätze) und beim `Lvwg`: § 21 (0 und 1 Treffer; der Treffer
ist nicht gelesen), §§ 40, 41 und 50 (je 0). Kein Rechtssatz. Entscheidungstexte (26. Dezember 2026), Suchworte ‚Tiroler
Mindestsicherungsgesetz‘: Justiz 8, VwGH 54, BVwG 7, LVwG 809 Treffer; nicht gelesen.

## Befunde

* **Beschlussfähigkeit des Beirats: acht von fünfzehn** (`beirat_beschlussfaehig_ab_acht`): Die Mitglieder nach § 40 Abs 3 sind fünfzehn;
  „mindestens die Hälfte“ verlangt acht.
* **Die fünf Säumnistage zählen nur Werktage** (`saeumnis_ostern`): Wird am Gründonnerstag 2027 (25. März) fällig, läuft die Frist wegen
  Karfreitag, Wochenende und Ostermontag bis Montag, 5. April.

## Nicht modelliert

* § 21 Abs 1, 2 und 12 (Kostenträger, Umfang des Zweckaufwands; die Hilfe nach § 14a trägt das Land), Abs 3 im Einzelnen (welche
  Zuflüsse anzurechnen sind), Abs 5 die Verteilung der Bezirkskosten auf die Gemeinden (der Text sagt nur „nach der Finanzkraft“,
  nicht, ob anteilig), Abs 8 Satz 1 und 4 (Mitteilung, Rückstände im Verwaltungsweg) und Satz 6: Ein Guthaben ist bis 30. Juni „des
  jeweiligen Jahres“ auszuzahlen; welches Jahr gemeint ist, ist offen.
* § 21 Abs 11: Zinsen für Teile eines Jahres (der Text nennt keine Zählweise).
* § 40 Abs 1 bis 6, 8 (Einberufung), 9, 11 (Umlaufbeschluss, außer: keine Stimme gilt als Ablehnung), 12 bis 14.
* § 41 Abs 2 letzter Satz („Solche Vereinbarungen sind zu befristen.“): ein Gebot ohne genannte Rechtsfolge, keine Rechnung.
* § 41 Abs 3 (Pflichtinhalte der Vereinbarung) und Abs 4 (Förderungen), § 39 und § 48, § 50 Abs 1 bis 9, 11 und 12 (Verantwortliche,
  Datenarten, Übermittlungen) und die Datenschutz-Grundverordnung (Löschpflichten aus Art 17).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21, 40, 41, 50 MSG Tir (Kostentragung, Säumnis, Stundung, Beirat, Löschfristen) | `saeumnis_ostern`, `beirat_beschlussfaehig_ab_acht`, `terminverlust_beispiel`

namespace AustrianLawLean.TMSG.Kostentragung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Gilt § 21 in der Fassung ab 1. Juli 2026 am `stichtag` (außer Kraft mit Ablauf des 31. Dezember 2028, § 53 Abs 4)? -/
def p21gilt (stichtag : Datum) : Bool := Datum.le ⟨2026, 7, 1⟩ stichtag && Datum.le stichtag ⟨2028, 12, 31⟩

/-! ## § 21 Abs 3, 5 und 6: Beiträge der Gemeinden -/

/-- § 21 Abs 5 Satz 1: 35 v. H. der vom Land nach Abs 3 zu tragenden Kosten, ohne die Kosten aus Vereinbarungen nach § 41 Abs 2. Die
    Vereinbarungskosten sind Teil der Landeskosten; sind sie höher, ist die Eingabe unmöglich (`none`). -/
def gemeindebeitrag (stichtag : Datum) (landeskosten vereinbarungskosten : Nat) : Option Nat :=
  if !p21gilt stichtag || decide (landeskosten < vereinbarungskosten) then none
  else some ((landeskosten - vereinbarungskosten) * 35 / 100)

/-- § 21 Abs 6: 35 v. H. der Kosten für Asylberechtigte, die das Land zunächst zur Gänze trägt (auf alle Gemeinden aufzuteilen). -/
def asylbeitrag (stichtag : Datum) (asylkosten : Nat) : Option Nat :=
  if !p21gilt stichtag then none else some (asylkosten * 35 / 100)

/-- Die Größen der Finanzkraft einer Gemeinde (§ 21 Abs 5 lit a bis e), alle in Cent und aus dem zweitvorangegangenen Jahr. -/
structure Finanzkraftdaten where
  /-- Messbetrag der Grundsteuer der land- und forstwirtschaftlichen Betriebe (lit a). -/
  messbetragA : Nat
  /-- Messbetrag der Grundsteuer der Grundstücke (lit b). -/
  messbetragB : Nat
  /-- Aufkommen der Kommunalsteuer (lit c). -/
  kommunalsteuer : Nat
  /-- Abgabenertragsanteile ohne Vorausanteil und Nächtigungsanteil (lit d). -/
  ertragsanteileOhne : Nat
  /-- Vorausanteil und Nächtigungsanteil nach § 13 Abs 6 und 8 FAG 2024 (lit e). -/
  vorausUndNaechtigung : Nat
  deriving Repr

/-- § 21 Abs 5: Die Finanzkraft mal 100 (so bleibt sie ganzzahlig): Grundsteuer mit Hebesatz 360 v. H. (das Aufkommen ist 3,6-mal der
    Messbetrag), 39 v. H. der Kommunalsteuer, die Ertragsanteile ohne Voraus- und Nächtigungsanteil, dazu deren Hälfte. -/
def finanzkraftMal100 (stichtag : Datum) (d : Finanzkraftdaten) : Option Nat :=
  if !p21gilt stichtag then none
  else some (360 * (d.messbetragA + d.messbetragB) + 39 * d.kommunalsteuer + 100 * d.ertragsanteileOhne
    + 50 * d.vorausUndNaechtigung)

/-! ## § 21 Abs 7 bis 11: Vorschüsse, Festsetzung, Säumnis, Stundung -/

/-- § 21 Abs 7: Ein Vorschuss beträgt höchstens ein Viertel des erwarteten Beitragsanteils. -/
def vorschussHoechstens (stichtag : Datum) (erwartet : Nat) : Option Nat :=
  if !p21gilt stichtag then none else some (erwartet / 4)

/-- § 21 Abs 8: letzter Tag, um die bescheidmäßige Festsetzung zu beantragen (vier Wochen ab Zustellung). -/
def festsetzungsantragEnde (r : Fristende.Regel) (zustellung : Datum) : Option Fristende.Ende :=
  if !p21gilt zustellung then none else some (r.ende Fristende.argKalender (zustellung.toTag + 28))

/-- § 21 Abs 8: Gilt die Mitteilung als vollstreckbarer Rückstandsausweis? `antrag` ist der Tag, an dem ein **schriftlicher** Antrag auf
    bescheidmäßige Festsetzung aufgegeben, elektronisch versendet oder persönlich abgegeben wurde (§ 33 Abs 3 AVG: nicht der Tag des
    Einlangens) (ein mündlicher ist `none`); ein Antrag nach Ablauf der Frist zählt nicht. -/
def rueckstandsausweis (r : Fristende.Regel) (zustellung : Datum) (antrag : Option Datum) (heute : Datum) : Option Wertung :=
  match festsetzungsantragEnde r zustellung with
  | none => none
  | some e => some (match antrag with
    | some a => nicht (e.rechtzeitig a.toTag)
    | none => nicht (e.rechtzeitig heute.toTag))

/-- Ist der Tag `t` in der fünftägigen Frist des § 21 Abs 9 nicht einzurechnen (Sa, So, Feiertag, Karfreitag, 24. Dezember)? -/
def freierTag (t : Nat) : Bool := Fristende.Regel.avg33.frei Fristende.argKalender false t

/-- Der `n`-te nicht freie Tag nach dem Tag `t`; `fuel` begrenzt die Suche. -/
def werktagNach : Nat → Nat → Nat → Nat
  | 0, t, _ => t
  | fuel + 1, t, n =>
    if n = 0 then t
    else werktagNach fuel (t + 1) (if freierTag (t + 1) then n else n - 1)

/-- § 21 Abs 9: letzter Tag, an dem ohne Säumniszuschlag geleistet werden kann. -/
def saeumnisfreiBis (faellig : Datum) : Option Datum :=
  if !p21gilt faellig then none else some (Datum.ofTag (werktagNach 40 faellig.toTag 5))

/-- § 21 Abs 9: Säumniszuschlag in Cent auf den aushaftenden Betrag, wenn er nicht spätestens am `saeumnisfreiBis` geleistet ist.
    `zahlung = none`: bis heute nicht geleistet (`heute`). -/
def saeumniszuschlag (faellig heute : Datum) (zahlung : Option Datum) (aushaftend : Nat) : Option Nat :=
  match saeumnisfreiBis faellig with
  | none => none
  | some frist => some (if Datum.le (zahlung.getD heute) frist then 0 else aushaftend * 4 / 100)

/-- § 21 Abs 10: Kann Stundung oder Ratenzahlung bewilligt werden? „kann“, wenn der schriftliche, begründete Antrag vor der Fälligkeit
    eingebracht ist, die wirtschaftlichen Verhältnisse es erfordern und die Einbringlichkeit nicht gefährdet ist. `antrag` ist der Tag
    der Einbringung; liegen Aufgabe und Einlangen auf verschiedenen Seiten der Fälligkeit, ist offen, welcher zählt. -/
def stundungMoeglich (antrag faellig : Datum) (schriftlichBegruendet : Bool) (erforderlich gefaehrdet : Wertung) :
    Option Wertung :=
  if !p21gilt antrag then none
  else some (und (ofBool schriftlichBegruendet)
    (und (if Datum.lt antrag faellig then ja else if antrag = faellig then offen else nein)
      (und erforderlich (nicht gefaehrdet))))

/-- § 21 Abs 11: Fälligkeit nach Terminverlust am zweitfolgenden Monatsersten nach dem `verlust`. -/
def terminverlustFaellig (verlust : Datum) : Option Datum :=
  if !p21gilt verlust then none
  else some (Datum.plusMonate ⟨verlust.jahr, verlust.monat, 1⟩ 2)

/-- § 21 Abs 11: jährliche Zinsen (4 v. H.) in Cent. -/
def jahreszinsen (stichtag : Datum) (betrag : Nat) : Option Nat :=
  if !p21gilt stichtag then none else some (betrag * 4 / 100)

/-! ## § 40: Mindestsicherungsbeirat -/

/-- § 40 Abs 3: die Mitglieder nach lit a bis g (drei Mitglieder der Landesregierung, ein Abteilungsleiter, drei Gemeindeverband, ein
    Innsbruck, drei Wohlfahrtspflege, je eines Arbeiterkammer, Wirtschaftskammer und Universität, eines Arbeitsmarktservice). -/
def beiratsmitglieder : Nat := 3 + 1 + 3 + 1 + 3 + 3 + 1

/-- § 40 Abs 10: Beschlussfähig, wenn alle ordnungsgemäß eingeladen wurden, der Vorsitzende oder ein Stellvertreter anwesend ist und
    mindestens die Hälfte der Mitglieder. -/
def beschlussfaehig (stichtag : Datum) (alleEingeladen vorsitz : Bool) (anwesend : Nat) : Option Bool :=
  if !Datum.le ⟨2024, 1, 1⟩ stichtag || decide (beiratsmitglieder < anwesend) then none
  else some (alleEingeladen && vorsitz && decide (beiratsmitglieder ≤ 2 * anwesend))

/-- Das Ergebnis einer Abstimmung. -/
inductive Ergebnis where
  /-- Beschluss gefasst. -/
  | angenommen
  /-- Kein Beschluss. -/
  | abgelehnt
  /-- Der Beirat ist nicht beschlussfähig (§ 40 Abs 10 Satz 1). -/
  | nichtBeschlussfaehig
  /-- Mehr Anwesende als Mitglieder oder mehr Stimmen als Anwesende: unmögliche Eingabe. -/
  | unmoeglich
  deriving DecidableEq, Repr

/-- § 40 Abs 10: Abstimmung in einer Sitzung mit `ja_` Stimmen unter `anwesend` Anwesenden; alle anderen (Nein, Enthaltung) zählen als
    Nein. Einen Beschluss gibt es nur im beschlussfähigen Beirat (`beschlussfaehig`). Bei Stimmengleichheit entscheidet, ob der
    Vorsitzende (oder sein Stellvertreter) dafür gestimmt hat. -/
def abstimmung (stichtag : Datum) (alleEingeladen vorsitz : Bool) (anwesend ja_ : Nat) (vorsitzDafuer : Bool) : Option Ergebnis :=
  if !Datum.le ⟨2024, 1, 1⟩ stichtag then none
  else some (if beiratsmitglieder < anwesend || anwesend < ja_ || (vorsitzDafuer && (ja_ == 0 || !vorsitz)) ||
      (vorsitz && !vorsitzDafuer && ja_ == anwesend) then .unmoeglich
    else if !(alleEingeladen && vorsitz && decide (beiratsmitglieder ≤ 2 * anwesend)) then .nichtBeschlussfaehig
    else if anwesend < 2 * ja_ then .angenommen
    else if 2 * ja_ = anwesend ∧ vorsitzDafuer then .angenommen else .abgelehnt)

/-- § 40 Abs 7: Ist die Bestellung zu widerrufen? Nur Mitglieder und Ersatzmitglieder nach Abs 3 lit c bis g (`bestelltesMitglied`); ja bei
    drei aufeinanderfolgenden unentschuldigt versäumten Sitzungen; der Text
    nennt keinen anderen Grund für die Pflicht (`offen`: der Widerruf bleibt sonst der Landesregierung überlassen). -/
def widerrufPflicht (stichtag : Datum) (bestelltesMitglied : Bool) (versaeumtInFolge : Nat) : Option Wertung :=
  if !Datum.le ⟨2024, 1, 1⟩ stichtag then none
  else some (if bestelltesMitglied ∧ 3 ≤ versaeumtInFolge then ja else offen)

/-! ## § 50 -/

/-- § 50 Abs 10: letzter Tag, bis zu dem zu löschen ist: sieben Jahre nach dem Ende. -/
def loeschungSpaetestens (ende : Datum) : Datum := Datum.plusJahre ende 7

/-- § 50 Abs 10: Muss am `heute` gelöscht sein? Nach sieben Jahren ja, außer die gesetzliche Ausnahme greift; vorher sagt der Text nur
    „längstens“ (`offen`). `ende`: Ende der Gewährung (lit a bis h) oder Auslaufen der Vereinbarung (lit i). `ausnahme`: für lit a bis h
    werden die Daten in anhängigen Verfahren weiter benötigt; für lit i zur Abrechnung, zum Abschluss oder zur Verlängerung von
    Vereinbarungen oder zur Festlegung von Kostensätzen. -/
def mussGeloeschtSein (ende heute : Datum) (ausnahme : Bool) : Option Wertung :=
  if !Datum.le ⟨2026, 7, 1⟩ heute then none
  else some (if ausnahme then nein
    else if Datum.lt (loeschungSpaetestens ende) heute then ja else offen)

/-! ## Sätze -/

/-- § 21 Abs 5: Der Beitrag übersteigt nie 35 v. H. der Landeskosten. -/
theorem gemeindebeitrag_hoechstens (s : Datum) (k v n : Nat) (h : gemeindebeitrag s k v = some n) : 100 * n ≤ 35 * k := by
  unfold gemeindebeitrag at h
  split at h
  · cases h
  · injection h with h
    subst h
    omega

/-- § 21 Abs 5: Die Finanzkraft wächst mit jedem ihrer Bestandteile (keine Größe wirkt senkend). -/
theorem finanzkraft_monoton (s : Datum) (d e : Finanzkraftdaten) (a b : Nat)
    (h1 : d.messbetragA ≤ e.messbetragA) (h2 : d.messbetragB ≤ e.messbetragB) (h3 : d.kommunalsteuer ≤ e.kommunalsteuer)
    (h4 : d.ertragsanteileOhne ≤ e.ertragsanteileOhne) (h5 : d.vorausUndNaechtigung ≤ e.vorausUndNaechtigung)
    (ha : finanzkraftMal100 s d = some a) (hb : finanzkraftMal100 s e = some b) : a ≤ b := by
  unfold finanzkraftMal100 at ha hb
  split at ha
  · cases ha
  · next h =>
    rw [ite_eq_right h] at hb
    injection ha with ha
    injection hb with hb
    omega

/-- § 21 Abs 7: Vier Vorschüsse an der Obergrenze übersteigen den erwarteten Anteil nicht. -/
theorem vorschuesse_grenze (s : Datum) (e v : Nat) (h : vorschussHoechstens s e = some v) : 4 * v ≤ e := by
  unfold vorschussHoechstens at h
  split at h
  · cases h
  · injection h with h
    subst h
    omega

/-- § 21 Abs 9 über Ostern 2027: Fällig am Gründonnerstag, 25. März. Karfreitag, Wochenende, Ostermontag zählen nicht; rechtzeitig ist
    noch Montag, der 5. April. Ostern 2026 liegt vor dem Geltungsbeginn (`none`). -/
theorem saeumnis_ostern :
    saeumnisfreiBis ⟨2026, 4, 2⟩ = none ∧ saeumnisfreiBis ⟨2027, 3, 25⟩ = some ⟨2027, 4, 5⟩ ∧
    saeumnisfreiBis ⟨2026, 12, 23⟩ = some ⟨2027, 1, 4⟩ := by
  decide +kernel

/-- § 21 Abs 9 an der Grenze (Fälligkeit 23. Dezember 2026): am 4. Jänner 2027 kein Zuschlag, am 5. 4 v. H. -/
theorem saeumnis_grenze :
    saeumniszuschlag ⟨2026, 12, 23⟩ ⟨2027, 2, 1⟩ (some ⟨2027, 1, 4⟩) 100000 = some 0 ∧
    saeumniszuschlag ⟨2026, 12, 23⟩ ⟨2027, 2, 1⟩ (some ⟨2027, 1, 5⟩) 100000 = some 4000 ∧
    saeumniszuschlag ⟨2026, 12, 23⟩ ⟨2027, 1, 4⟩ none 100000 = some 0 ∧
    saeumniszuschlag ⟨2026, 12, 23⟩ ⟨2027, 1, 5⟩ none 100000 = some 4000 ∧
    saeumniszuschlag ⟨2029, 1, 2⟩ ⟨2029, 2, 1⟩ none 100000 = none := by
  decide +kernel

/-- § 21 Abs 11: Nach Terminverlust am 1. oder 31. März 2027 wird das Offene erst am 1. Mai fällig (nicht am ersten folgenden
    Monatsersten). -/
theorem terminverlust_beispiel :
    terminverlustFaellig ⟨2027, 3, 1⟩ = some ⟨2027, 5, 1⟩ ∧ terminverlustFaellig ⟨2027, 3, 31⟩ = some ⟨2027, 5, 1⟩ ∧
    terminverlustFaellig ⟨2027, 12, 15⟩ = some ⟨2028, 2, 1⟩ ∧ terminverlustFaellig ⟨2029, 1, 1⟩ = none := by
  decide +kernel

/-- § 21 Abs 11: Für die zwölf Monate des Jahres 2027 (je am 28.) liegt die Fälligkeit nach dem Verlust (kein ∀ über alle Daten). -/
theorem terminverlust_spaeter_2027 :
    (List.range 12).all (fun m => match terminverlustFaellig ⟨2027, m + 1, 28⟩ with
      | some f => Datum.lt ⟨2027, m + 1, 28⟩ f
      | none => false) = true := by
  decide +kernel

/-- § 40 Abs 3 und 10: Von fünfzehn Mitgliedern müssen acht anwesend sein. -/
theorem beirat_beschlussfaehig_ab_acht (n : Nat) (hn : n ≤ 15) : beschlussfaehig ⟨2027, 1, 1⟩ true true n = some true ↔ 8 ≤ n := by
  have h : Datum.le ⟨2024, 1, 1⟩ ⟨2027, 1, 1⟩ = true := by decide
  unfold beschlussfaehig
  have hm : beiratsmitglieder = 15 := rfl
  have hk : decide (15 < n) = false := decide_eq_false (by omega)
  simp only [h, hm, hk, Bool.not_true, Bool.or_self, Bool.false_eq_true, ↓reduceIte, Bool.and_self, Bool.true_and]
  constructor
  · intro x
    have := of_decide_eq_true (Option.some.inj x)
    omega
  · intro x
    have : 15 ≤ 2 * n := by omega
    rw [decide_eq_true this]

/-- § 40 Abs 10: Stimmenthaltung gilt als Ablehnung: Bei acht Anwesenden reichen drei Ja gegen null Nein nicht. -/
theorem enthaltung_zaehlt_als_nein :
    abstimmung ⟨2027, 1, 1⟩ true true 8 3 true = some .abgelehnt ∧ abstimmung ⟨2027, 1, 1⟩ true true 8 4 true = some .angenommen ∧
    abstimmung ⟨2027, 1, 1⟩ true true 8 4 false = some .abgelehnt ∧ abstimmung ⟨2027, 1, 1⟩ true true 8 5 false = some .angenommen ∧
    abstimmung ⟨2027, 1, 1⟩ true true 8 9 true = some .unmoeglich ∧ abstimmung ⟨2023, 12, 31⟩ true true 8 5 true = none := by
  decide

example : gemeindebeitrag ⟨2027, 1, 1⟩ 100 101 = none ∧ gemeindebeitrag ⟨2027, 1, 1⟩ 100 100 = some 0 ∧
    gemeindebeitrag ⟨2027, 1, 1⟩ 100000000 20000000 = some 28000000 ∧ gemeindebeitrag ⟨2029, 1, 1⟩ 100 0 = none ∧
    gemeindebeitrag ⟨2026, 6, 30⟩ 100 0 = none ∧ asylbeitrag ⟨2028, 12, 31⟩ 10000 = some 3500 ∧ asylbeitrag ⟨2029, 1, 1⟩ 1 = none := by
  decide +kernel
example : finanzkraftMal100 ⟨2027, 1, 1⟩ ⟨100, 200, 1000, 500, 80⟩ = some 201000 ∧
    finanzkraftMal100 ⟨2029, 1, 1⟩ ⟨100, 200, 1000, 500, 80⟩ = none := by decide +kernel
example : vorschussHoechstens ⟨2027, 1, 1⟩ 1000003 = some 250000 ∧ jahreszinsen ⟨2027, 1, 1⟩ 100000 = some 4000 ∧
    jahreszinsen ⟨2029, 1, 1⟩ 1 = none := by decide +kernel
example : festsetzungsantragEnde .avg33 ⟨2026, 11, 27⟩ = some (.am (Datum.toTag ⟨2026, 12, 28⟩)) ∧
    rueckstandsausweis .avg33 ⟨2026, 11, 27⟩ none ⟨2026, 12, 28⟩ = some nein ∧
    rueckstandsausweis .avg33 ⟨2026, 11, 27⟩ none ⟨2026, 12, 29⟩ = some ja ∧
    rueckstandsausweis .avg33 ⟨2026, 11, 27⟩ (some ⟨2026, 12, 28⟩) ⟨2027, 2, 1⟩ = some nein ∧
    rueckstandsausweis .avg33 ⟨2026, 11, 27⟩ (some ⟨2026, 12, 29⟩) ⟨2027, 2, 1⟩ = some ja ∧
    rueckstandsausweis .avg33 ⟨2026, 6, 30⟩ none ⟨2027, 1, 1⟩ = none := by decide +kernel
example : stundungMoeglich ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ true ja nein = some ja ∧
    stundungMoeglich ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ true ja nein = some offen ∧
    stundungMoeglich ⟨2027, 3, 3⟩ ⟨2027, 3, 2⟩ true ja nein = some nein ∧
    stundungMoeglich ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ false ja nein = some nein ∧
    stundungMoeglich ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ true ja ja = some nein := by decide +kernel
example : beschlussfaehig ⟨2027, 1, 1⟩ true true 8 = some true ∧ beschlussfaehig ⟨2027, 1, 1⟩ true true 7 = some false ∧
    beschlussfaehig ⟨2027, 1, 1⟩ false true 15 = some false ∧ beschlussfaehig ⟨2027, 1, 1⟩ true false 15 = some false := by decide
example : widerrufPflicht ⟨2027, 1, 1⟩ true 3 = some ja ∧ widerrufPflicht ⟨2027, 1, 1⟩ true 2 = some offen ∧
    widerrufPflicht ⟨2027, 1, 1⟩ false 3 = some offen ∧ beschlussfaehig ⟨2027, 1, 1⟩ true true 16 = none ∧
    abstimmung ⟨2027, 1, 1⟩ true true 0 0 true = some .unmoeglich ∧
    abstimmung ⟨2027, 1, 1⟩ true true 16 9 true = some .unmoeglich ∧
    abstimmung ⟨2027, 1, 1⟩ true true 8 8 false = some .unmoeglich ∧ abstimmung ⟨2027, 1, 1⟩ true true 8 7 false = some .angenommen ∧
    abstimmung ⟨2027, 1, 1⟩ true true 1 1 true = some .nichtBeschlussfaehig ∧
    abstimmung ⟨2027, 1, 1⟩ true true 7 7 true = some .nichtBeschlussfaehig ∧
    abstimmung ⟨2027, 1, 1⟩ false true 15 15 true = some .nichtBeschlussfaehig ∧
    abstimmung ⟨2027, 1, 1⟩ true false 15 15 false = some .nichtBeschlussfaehig := by decide
example : loeschungSpaetestens ⟨2027, 3, 1⟩ = ⟨2034, 3, 1⟩ ∧ mussGeloeschtSein ⟨2020, 3, 1⟩ ⟨2027, 3, 1⟩ false = some offen ∧
    mussGeloeschtSein ⟨2020, 3, 1⟩ ⟨2027, 3, 2⟩ false = some ja ∧ mussGeloeschtSein ⟨2020, 3, 1⟩ ⟨2027, 3, 2⟩ true = some nein ∧
    mussGeloeschtSein ⟨2010, 1, 1⟩ ⟨2026, 6, 30⟩ false = none := by decide +kernel

end AustrianLawLean.TMSG.Kostentragung
