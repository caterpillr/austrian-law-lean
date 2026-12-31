import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Bergwachtgesetz 2003: Bestellung, Anwärter, Zuverlässigkeit, Verzicht (§§ 2, 8)

Keine Rechtsauskunft. Siehe README.

Fassung: Tiroler Bergwachtgesetz 2003, Gesetzesnummer `20000267`, RIS, geltende Fassung am 31. Dezember 2026: § 2 (`LTI40050078`, seit 1. Jänner 2024), § 8 (`LTI40009545`, seit 1. Jänner 2003).

Frühere Fassung: § 2 Abs 3 und 4 haben vom 1. Jänner 2020 bis 31. Dezember 2023 anders gelautet (`LTI40043367`: Zeugnis statt Gutachten, Strafregisterbescheinigung statt Strafregisterauskunft). Deshalb liefern `bergwaechterVoraussetzungen` und `anwaerterVoraussetzungen` für Stichtage vor dem 1. Jänner 2024 `offen`. Die Fassung vor 2020 ist nicht geprüft.

Wortlaut (Auszug, Fassung vom 31. Dezember 2026):
* § 2 Abs 2: „Zu Bergwächtern dürfen nur Personen bestellt werden, die“
* § 2 Abs 4: „Nicht zuverlässig ist eine Person, wenn sie wegen einer vorsätzlichen, mit mehr als einjähriger Freiheitsstrafe bedrohten Handlung oder wegen einer strafbaren Handlung gegen fremdes Vermögen von einem Gericht verurteilt worden ist, es sei denn, dass die Verurteilung getilgt ist“ (der Satz geht weiter: die Ausnahme gilt auch bei der Beschränkung nach § 6 TilgungsG oder einer vergleichbaren Vorschrift eines anderen Staates)
* § 2 Abs 6: „Für die Tätigkeit als Anwärter kann die Bezirksverwaltungsbehörde Personen, die das 16. Lebensjahr vollendet haben“
* § 2 Abs 7: „Die Dienstprüfung ist spätestens zwei Jahre nach der Bestellung zum Anwärter vor der Bezirksverwaltungsbehörde abzulegen.“
* § 8 Abs 2 lit d: „der Bergwächter oder der Anwärter seiner Verpflichtung zur Aus- und Fortbildung nicht nachgekommen ist“
* § 8 Abs 4: „Als Verzicht gilt, wenn der Anwärter die Dienstprüfung nach § 2 Abs. 7 auch beim dritten Antreten nicht besteht“
  (Satz 1, ohne Nachfrist). Wer nicht innerhalb der Frist angetreten ist oder das Schulungsprogramm nach § 30 Abs 1 nicht
  innerhalb der Frist absolviert hat, ist nach Satz 3 mit einer Nachfrist von einem Jahr aufzufordern; „Nach fruchtlosem Ablauf
  dieser Nachfrist ist der Verzicht wirksam.“ Das Modell liest Satz 2 (Schulungsprogramm) zusammen mit Satz 3 (Lesart).

## Rechtsprechung

Abgefragt am 31. Dezember 2026 im RIS (Suchworte ‚BergwachtG Tir 2003‘ bei Vwgh, Lvwg, Vfgh, Justiz; der Lvwg-Treffer ist unten genannt). Keine Rechtssätze zu § 2 oder § 8 gefunden.

* **LVwG Tirol 25. 4. 2025, LVwG-2025/18/0515-5** (ECLI:AT:LVWGTI:2025:LVwG.2025.18.0515.5; Entscheidungstext, kein Rechtssatz; ein Landesverwaltungsgericht, keine Höchstinstanz): Der Widerruf nach § 8 Abs 2 lit d wurde aufgehoben. Die Pflicht zur Fortbildung bestand nach dem Entscheidungstext nicht mehr, weil der Bezirksleiter nach § 12 Abs 2 der Durchführungsverordnung LGBl. Nr. 26/2003 (im RIS gelesen am 31. Dezember 2026) eine Befreiung ausgesprochen hatte. Dort: „In besonderen Fällen, die eine Befreiung von der Dienstverpflichtung begründen (wie Krankheit, besondere berufliche Umstände oder Präsenzdienst) besteht diese Verpflichtung nicht; die Entscheidung darüber obliegt dem Bezirksleiter.“ Dazu: »Der maßgebliche Sachverhalt hat sich somit insofern verändert, als dass für den Beschwerdeführer keine Verpflichtung zur Fortbildung im Jahr 2024 mehr besteht.« Das Gericht stützt sich auf die Rechtslage zum Entscheidungszeitpunkt. Das Modell übernimmt die Befreiung als Eingabe (`befreit`).

**Annahmen (Lesarten):**
* Abs 4 nennt die Fälle, in denen eine Person nicht zuverlässig ist. Das Modell liest die Aufzählung als abschließend für die Feststellung; alle anderen Umstände der Zuverlässigkeit bleiben die Wertung `zuverlaessig`.
* Die Verurteilung muss rechtskräftig sein; das Modell nimmt die Eingabe `gerichtlich` als Tatsache.
* Die Dauer der Tätigkeit als Anwärter (lit g, „mindestens zwölfmonatig“) zählt das Modell in vollen Monaten; wie der Zeitraum genau gezählt wird, sagt der Text nicht.
* Die Nachfrist von einem Jahr (§ 8 Abs 4) beginnt mit dem Tag der Aufforderung; der Text sagt nicht, ob mit Zustellung.
* Eine Befreiung von der Fortbildungspflicht (§ 12 Abs 2 DVO) geht ausschließlich über die Eingabe `befreit`; das Modell prüft ihre Voraussetzungen nicht.

## Geltungsbeginn

Die Voraussetzungsfunktionen (`bergwaechterVoraussetzungen`, `anwaerterVoraussetzungen`) rechnen für Stichtage ab 1. Jänner 2024 (§ 2 Abs 3 und 4 in dieser Fassung); davor ist das Ergebnis `offen`. Die Fristfunktionen prüfen nur, ob der Tag ab 2000 liegt (`zaehlbar`). Für Fristen vor dem Inkrafttreten (1. Jänner 2003) prüft das Modell nichts; ein Ergebnis dort ist nicht gesichert.

COVID-19: Eine Frist, deren Lauf den Zeitraum vom 22. März bis 30. April 2020 berührt, ist `offen`, weil das COVID-19-VwBG die Hemmung des Frühjahrs 2020 vorsieht und das Modell sie nicht rechnet (Funktion `covidBeruehrt`; Lesart, nicht am Wortlaut dieses Gesetzes geprüft).

## Fristen

Die Fristen rechnen über `Grundlagen/Fristende`: § 2 Abs 7 und § 8 Abs 4 mit der Regel `r` (Verschiebung auf den nächsten Werktag nach § 33 Abs 2 AVG oder einem anderen Rahmen als Parameter). Die Monatsfrist zählt wie § 902 Abs 2 ABGB (Lesart, auch für Verwaltungsfristen; § 32 AVG ist nicht gelesen). Ob eine Frist an einem Samstag, Sonntag, Feiertag oder Karfreitag endet, entscheidet der Kalender, nicht das Modell von Hand. Liegt das Ende zwischen dem gerechneten und dem verschobenen Tag, ist das Ergebnis `offen`.

## Nicht modelliert

* @nicht-modelliert 20000267/p2/abs1: Bestellung durch Bescheid, Zustimmung der Person und Anhörung der Tiroler Bergwacht (Verfahren, kein Rechenschritt). Die Funktionen prüfen nur die persönlichen Voraussetzungen des Abs 2 und 6.
* @nicht-modelliert 20000267/p2/abs3: Gutachten des Amtsarztes; sein Ergebnis ist die Wertung `geeignet` (Eingabe), das Verfahren nicht.
* @nicht-modelliert 20000267/p2/abs8: Verständigung der Landesregierung und der Tiroler Bergwacht.
* @nicht-modelliert 20000267/p8@LTI40009545/abs1: Erlöschen durch Tod, Widerruf und Verzicht als Tatsache; der Verzicht nach Abs 4 ist modelliert.
* @nicht-modelliert 20000267/p8@LTI40009545/abs2: der Widerruf selbst; nur lit d (Fortbildung) wird als Grund geprüft. lit a (Wegfall von § 2 Abs 2 lit a bis d) ist nicht modelliert; lit b, c und e sind Wertungen über das Verhalten.
* @nicht-modelliert 20000267/p8@LTI40009545/abs3: Wirksamkeit des freiwilligen Verzichts mit dem Einlangen der schriftlichen Erklärung oder einem späteren Termin; die Verzichtslage nach Abs 4 ist eine andere.
* @nicht-modelliert 20000267/p8@LTI40009545/abs5: Streichung aus dem Verzeichnis und Verständigungen.
* Die Aufforderung mit Nachfrist (§ 8 Abs 4 dritter Satz) ist eine Pflicht der Behörde; das Modell nimmt sie an, wenn `aufgefordertAm` gesetzt ist. Die Fristen nach § 2 Abs 7 und § 30 Abs 1 selbst geben die Eingabe
  `fristVersaeumt`; die Frist nach § 30 Abs 1 ist nicht gerechnet.
* Die Dienstvorschrift (§ 6), der Kostenersatz (§ 7), die Organe, Wahlen und Amtsdauer (§§ 9 bis 22), die Gebarung (§ 23), die Aufsicht (§§ 25 bis 27), der Datenschutz (§ 29), die Übergangsbestimmungen (§ 30) und das Inkrafttreten (§ 31) liegen außerhalb dieser Datei.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2, 8 Tir. Bergwachtgesetz 2003 | `bergwaechterVoraussetzungen`, `verzichtWirksam`, `dienstpruefungRechtzeitig`

namespace AustrianLawLean.TirBergwachtG.Bestellung

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung Grundlagen.Fristende

/-- Das Modell zählt Tage ab dem 1. Jänner 2000 (`Datum.toTag`). Vor diesem Tag rechnet es keine Frist. -/
def zaehlbar (d : Datum) : Bool := Datum.le ⟨2000, 1, 1⟩ d

/-- Das Ende, das das Modell nicht rechnen kann: `offen` für jeden Tag ab dem 1. Jänner 2000. -/
def unbekanntesEnde : Ende := .offen 0 1000000000

/-- Ein Fristende an dem Tag `t`, verschoben nach der Regel `r`; zwischen dem gerechneten und dem verschobenen Tag `offen`. -/
def fristEnde (r : Regel) (t : Nat) : Ende :=
  Ende.aus t ((Fristfunktion.handlung r).ende argKalender t).spaet

/-- Berührt der Lauf einer Frist, die am Tag `start` begann und spätestens am Ende `x` endet, den Zeitraum vom 22. März bis
30. April 2020? Dann ist die Frist wegen der nicht gerechneten Hemmung (COVID-19-VwBG) `offen`. -/
def covidBeruehrt (start : Datum) (x : Ende) : Bool :=
  Datum.le start ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (Datum.ofTag x.spaet)

/-- Eine Frist mit dem Ende `x` bleibt `offen`, wenn die Hemmung des Frühjahrs 2020 sie berührt. -/
def fristMitCovid (start : Datum) (x : Ende) : Ende :=
  if covidBeruehrt start x then unbekanntesEnde else x

/-- Das Datum, ab dem die Fassung von § 2 Abs 3 und 4 gilt, die diese Datei modelliert. -/
def geltungsbeginn : Datum := ⟨2024, 1, 1⟩

/-- Das Ende einer Frist von `n` Monaten nach dem Tag `e`: der entsprechende Tag, sonst der letzte Tag des Monats (§ 902 Abs 2
ABGB, Lesart). Die Verschiebung nach der Regel `r` steht in `Fristende`. -/
def monatsEnde (r : Regel) (e : Datum) (n : Nat) : Ende :=
  if zaehlbar e then fristMitCovid e (fristEnde r (e.plusMonate n).toTag) else unbekanntesEnde

/-- Eine gerichtliche Verurteilung, wie § 2 Abs 4 sie nennt. Alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Verurteilung where
  /-- Von einem Gericht verurteilt. -/
  gerichtlich : Bool
  /-- Die Tat ist vorsätzlich begangen worden. -/
  vorsaetzlich : Bool
  /-- Die Tat ist mit mehr als einjähriger Freiheitsstrafe bedroht. -/
  mehrAlsEinJahrBedroht : Bool
  /-- Die Tat ist eine strafbare Handlung gegen fremdes Vermögen. -/
  gegenFremdesVermoegen : Bool
  /-- Die Verurteilung ist getilgt oder unterliegt der Beschränkung des § 6 TilgungsG oder einer vergleichbaren Vorschrift. -/
  getilgt : Bool

/-- § 2 Abs 4: steht fest, dass die Person nicht zuverlässig ist? Nicht zuverlässig ist, wer wegen einer vorsätzlichen, mit mehr als einjähriger
Freiheitsstrafe bedrohten Tat verurteilt worden ist, oder wegen einer Vermögenstat. Die Tilgung oder die Beschränkung der Auskunft aus dem
Strafregister hebt beides auf (`getilgt`).
    * @key 20000267/p2/abs4 -/
def unzuverlaessigFestgestellt (v : Verurteilung) : Bool :=
  v.gerichtlich && ((v.vorsaetzlich && v.mehrAlsEinJahrBedroht) || v.gegenFremdesVermoegen) && !v.getilgt

/-- Die Eingaben für eine Bewerberin oder einen Bewerber. Tatsachen sind Pflichtfelder; Wertungen haben die Voreinstellung `offen`. -/
structure Bewerber where
  /-- § 2 Abs 2 lit a: volljährig. -/
  volljaehrig : Bool
  /-- § 2 Abs 2 lit a: entscheidungsfähig. -/
  entscheidungsfaehig : Bool
  /-- § 2 Abs 2 lit a: keine aufrechte Vertretung nach § 1034 ABGB. -/
  keineVertretung : Bool
  /-- § 2 Abs 2 lit b: österreichischer Staatsbürger. -/
  oesterreichischerStaatsbuerger : Bool
  /-- § 2 Abs 2 lit c: Hauptwohnsitz in Tirol. -/
  hauptwohnsitzTirol : Bool
  /-- § 2 Abs 6: das 16. Lebensjahr vollendet (Anwärter). -/
  vollendet16 : Bool
  /-- § 2 Abs 2 lit f, Abs 5: Zeugnis über einen Erste-Hilfe-Kurs in Stunden; `none`, wenn kein Zeugnis vorgelegt wird. -/
  ersteHilfeStunden : Option Nat
  /-- § 2 Abs 5: der Kurs ist während der Tätigkeit als Anwärter abgelegt worden. -/
  kursWaehrendAnwaerter : Bool
  /-- § 2 Abs 5: eine mindestens gleichwertige Ausbildung nachgewiesen. -/
  ersteHilfeGleichwertig : Bool
  /-- § 2 Abs 2 lit g: vollendete Monate der Tätigkeit als Anwärter (Lesart, siehe Kopf). -/
  anwaerterMonate : Nat
  /-- § 2 Abs 4 und 2 lit d: alle gerichtlichen Verurteilungen der Person (leere Liste, wenn keine). -/
  vorstrafen : List Verurteilung
  /-- § 2 Abs 2 lit d: körperlich und geistig geeignet (Abs 3: Gutachten des Amtsarztes). -/
  geeignet : Wertung := .offen
  /-- § 2 Abs 2 lit e: fachlich geeignet (Abs 7: Dienstprüfung). -/
  fachlichGeeignet : Wertung := .offen
  /-- § 2 Abs 2 lit d: zuverlässig, außerhalb der Fälle des Abs 4. -/
  zuverlaessig : Wertung := .offen

/-- § 2 Abs 5: die Erste-Hilfe-Kenntnisse sind nachgewiesen, wenn ein Zeugnis über mindestens 16 Stunden während der Tätigkeit als Anwärter
vorliegt oder eine gleichwertige Ausbildung.
    * @key 20000267/p2/abs5 -/
def ersteHilfeFestgestellt (b : Bewerber) : Bool :=
  b.ersteHilfeGleichwertig || (b.kursWaehrendAnwaerter && match b.ersteHilfeStunden with
    | some h => decide (16 ≤ h)
    | none => false)

/-- § 2 Abs 4 und Abs 2 lit d (Zuverlässigkeit): feststehende Unzuverlässigkeit ist `nein`, sonst entscheidet die Wertung. -/
def zuverlaessigkeit (b : Bewerber) : Wertung :=
  if b.vorstrafen.any unzuverlaessigFestgestellt then .nein else b.zuverlaessig

/-- § 2 Abs 2 (Bergwächter): erfüllt die Person die persönlichen Voraussetzungen der Bestellung (lit a bis g)? Feststehende Mängel
(Volljährigkeit, Entscheidungsfähigkeit, keine Vertretung, Staatsbürgerschaft, Hauptwohnsitz, Erste Hilfe, zwölf Monate Anwärter) ergeben
`nein`, bevor die Wertungen gelesen werden; sonst entscheiden Zuverlässigkeit, körperliche und fachliche Eignung. Vor dem Stichtag `offen`.
    * @key 20000267/p2/abs2 -/
def bergwaechterVoraussetzungen (stichtag : Datum) (b : Bewerber) : Wertung :=
  if !Datum.le geltungsbeginn stichtag then .offen
  else if !(b.volljaehrig && b.entscheidungsfaehig && b.keineVertretung && b.oesterreichischerStaatsbuerger
      && b.hauptwohnsitzTirol && ersteHilfeFestgestellt b && decide (12 ≤ b.anwaerterMonate)) then .nein
  else und (zuverlaessigkeit b) (und b.geeignet b.fachlichGeeignet)

/-- § 2 Abs 6: erfüllt die Person die persönlichen Voraussetzungen für die Anwärterschaft? Voraussetzungen sind das 16. Lebensjahr, die
Staatsbürgerschaft und der Hauptwohnsitz (lit b und c) sowie Zuverlässigkeit und körperliche Eignung (lit d). Vor dem Stichtag `offen`.
    * @key 20000267/p2/abs6 -/
def anwaerterVoraussetzungen (stichtag : Datum) (b : Bewerber) : Wertung :=
  if !Datum.le geltungsbeginn stichtag then .offen
  else if !(b.vollendet16 && b.oesterreichischerStaatsbuerger && b.hauptwohnsitzTirol) then .nein
  else und (zuverlaessigkeit b) b.geeignet

/-- § 2 Abs 7: die Dienstprüfung ist spätestens zwei Jahre nach der Bestellung zum Anwärter abzulegen. Ergebnis für einen Tag `tag`:
`ja` bis zum gerechneten Ende, `offen` zwischen dem gerechneten und dem verschobenen Ende, sonst `nein`. Die Frist gilt nur ab 2000 und
ohne COVID-Hemmung (`covidBeruehrt`).
    * @key 20000267/p2/abs7 -/
def dienstpruefungRechtzeitig (r : Regel) (bestellt tag : Datum) : Wertung :=
  if !zaehlbar bestellt then .offen
  else (monatsEnde r bestellt 24).rechtzeitig tag.toTag

/-- Die Lage eines Anwärters oder Bergwächters, auf die § 8 Abs 4 sich bezieht. -/
structure Verzichtslage where
  /-- § 8 Abs 4 erster Satz: die Dienstprüfung auch beim dritten Antreten nicht bestanden, oder der Anwärter weigert sich überhaupt,
  zur Dienstprüfung anzutreten. Gilt sofort als Verzicht. -/
  dritterFehlversuchOderWeigerung : Bool
  /-- § 8 Abs 4 dritter Satz: die Frist nach § 2 Abs 7 oder § 30 Abs 1 zum Antreten bzw. Absolvieren ist versäumt. -/
  fristVersaeumt : Bool
  /-- § 8 Abs 4 dritter Satz: Tag der Aufforderung mit einer Nachfrist von einem Jahr; `none`, wenn keine Aufforderung ergangen ist. -/
  aufgefordertAm : Option Datum
  /-- Innerhalb der Nachfrist zum Antreten erschienen. -/
  nachfristAngetreten : Bool
  /-- Innerhalb der Nachfrist bestanden oder absolviert (Lesart: dann kein Verzicht). -/
  nachfristErfuellt : Bool

/-- § 8 Abs 4: Ist der Verzicht heute wirksam? Der dritte Fehlversuch und die Weigerung gelten sofort als Verzicht (`ja`). Bei
versäumter Frist (Antreten zur Dienstprüfung oder Schulungsprogramm) wirkt der Verzicht erst nach der Nachfrist: `offen`, solange keine Aufforderung ergangen
ist; `nein`, wenn die Nachfrist erfüllt wurde oder der Anwärter innerhalb der Nachfrist angetreten ist; `nein`, solange die
Nachfrist läuft, und `ja` nach dem fruchtlosen Ablauf. Ohne Tatbestand `nein`.
    * @key 20000267/p8@LTI40009545/abs4 -/
def verzichtWirksam (r : Regel) (heute : Datum) (l : Verzichtslage) : Wertung :=
  if l.dritterFehlversuchOderWeigerung then .ja
  else if !l.fristVersaeumt then .nein
  else match l.aufgefordertAm with
    | none => .offen
    | some a =>
      if !zaehlbar a then .offen
      else if l.nachfristErfuellt then .nein
      else if l.nachfristAngetreten then .nein
      else Wertung.nicht ((monatsEnde r a 12).rechtzeitig heute.toTag)

/-- § 8 Abs 2 lit d: Widerrufsgrund Fortbildung, wenn die Pflicht versäumt und die Person nicht befreit ist. Die Befreiung steht in der
Durchführungsverordnung (§ 12 Abs 2) und wird als Eingabe übernommen.
    * @key 20000267/p8@LTI40009545/abs2/litd -/
def fortbildungWiderrufsgrundFestgestellt (versaeumt befreit : Bool) : Bool :=
  versaeumt && !befreit

/-- Eine Person, die die Fortbildung versäumt hat und befreit ist, ist kein Widerrufsfall nach § 8 Abs 2 lit d. -/
theorem befreit_kein_widerrufsgrund (versaeumt : Bool) :
    fortbildungWiderrufsgrundFestgestellt versaeumt true = false := by
  cases versaeumt <;> rfl

/-- Feststehende Unzuverlässigkeit: Getilgte (oder beschränkte) Verurteilungen sind nie ein Grund nach § 2 Abs 4. -/
theorem getilgt_nie_unzuverlaessig (v : Verurteilung) (h : v.getilgt = true) :
    unzuverlaessigFestgestellt v = false := by
  simp [unzuverlaessigFestgestellt, h]

/-- Feststehende Mängel gehen vor den Wertungen: fehlt die Erste Hilfe, ist die Bestellung nach § 2 Abs 2 lit f `nein`, auch wenn
alle Wertungen `ja` sind. -/
theorem ohne_erste_hilfe_nein (stichtag : Datum) (b : Bewerber) (hs : Datum.le geltungsbeginn stichtag = true)
    (hb : ersteHilfeFestgestellt b = false) : bergwaechterVoraussetzungen stichtag b = .nein := by
  simp [bergwaechterVoraussetzungen, hs, hb]

/-- Kein Tatbestand des § 8 Abs 4 (weder Fehlversuch noch Weigerung noch versäumte Frist): kein Verzicht. -/
theorem ohne_tatbestand_kein_verzicht (r : Regel) (heute : Datum) (l : Verzichtslage)
    (h1 : l.dritterFehlversuchOderWeigerung = false)
    (h3 : l.fristVersaeumt = false) : verzichtWirksam r heute l = .nein := by
  simp [verzichtWirksam, h1, h3]

/-- Keine Verurteilung. -/
def keineVorstrafe : Verurteilung := ⟨false, false, false, false, false⟩

/-- Muster: eine erwachsene Person mit allen Nachweisen, ohne Vorstrafen. -/
def musterBewerber : Bewerber :=
  { volljaehrig := true, entscheidungsfaehig := true, keineVertretung := true,
    oesterreichischerStaatsbuerger := true, hauptwohnsitzTirol := true, vollendet16 := true,
    ersteHilfeStunden := some 16, kursWaehrendAnwaerter := true, ersteHilfeGleichwertig := false,
    anwaerterMonate := 12, vorstrafen := [],
    geeignet := .ja, fachlichGeeignet := .ja, zuverlaessig := .ja }

/-- Die Muster-Person mit elf Monaten Anwärterzeit ist nicht bestellbar: `nein`, denn die Dauer ist eine Tatsache. -/
theorem muster_elf_monate : bergwaechterVoraussetzungen ⟨2026, 6, 1⟩ { musterBewerber with anwaerterMonate := 11 } = .nein := by
  decide +kernel

/-- Beispiel: Die Muster-Person ist bestellbar; vor dem 1. Jänner 2024 bleibt das Ergebnis offen. -/
theorem muster_bestellbar : bergwaechterVoraussetzungen ⟨2026, 6, 1⟩ musterBewerber = .ja ∧
    bergwaechterVoraussetzungen ⟨2023, 12, 31⟩ musterBewerber = .offen := by
  decide +kernel

/-- Beispiel für die Dienstprüfung: bestellt am 29. Februar 2024, gerechnetes Ende 28. Februar 2026 (ein Samstag). Der Montag danach,
2. März 2026, ist nach § 33 Abs 2 AVG das verschobene Ende: dazwischen `offen`, erst am 3. März `nein`. -/
theorem dienstpruefung_schaltjahr : dienstpruefungRechtzeitig Regel.avg33 ⟨2024, 2, 29⟩ ⟨2026, 2, 27⟩ = .ja ∧
    dienstpruefungRechtzeitig Regel.avg33 ⟨2024, 2, 29⟩ ⟨2026, 3, 2⟩ = .offen ∧
    dienstpruefungRechtzeitig Regel.avg33 ⟨2024, 2, 29⟩ ⟨2026, 3, 3⟩ = .nein := by
  decide +kernel

/-- Beispiele für den Verzicht. Der dritte Fehlversuch ist sofort wirksam. Bei versäumter Frist und Aufforderung am 2. März 2026 (Nachfrist
bis 2. März 2027, ein Dienstag) ist der Verzicht am 1. Juni 2026 noch nicht wirksam und am 1. April 2027 wirksam. -/
theorem tirbg_verzicht_beispiele :
    verzichtWirksam Regel.avg33 ⟨2026, 6, 1⟩ ⟨true, false, none, false, false⟩ = .ja ∧
    verzichtWirksam Regel.avg33 ⟨2026, 6, 1⟩ ⟨false, true, some ⟨2026, 3, 2⟩, false, false⟩ = .nein ∧
    verzichtWirksam Regel.avg33 ⟨2027, 4, 1⟩ ⟨false, true, some ⟨2026, 3, 2⟩, false, false⟩ = .ja ∧
    verzichtWirksam Regel.avg33 ⟨2027, 4, 1⟩ ⟨false, true, some ⟨2026, 3, 2⟩, true, false⟩ = .nein ∧
    verzichtWirksam Regel.avg33 ⟨2027, 4, 1⟩ ⟨false, true, some ⟨2026, 3, 2⟩, false, true⟩ = .nein ∧
    verzichtWirksam Regel.avg33 ⟨2027, 4, 1⟩ ⟨false, true, none, false, false⟩ = .offen := by
  decide +kernel

/-- Beispiel für den Widerruf wegen Fortbildung (Entscheidung LVwG Tirol 25. April 2025,
ECLI:AT:LVWGTI:2025:LVwG.2025.18.0515.5): versäumt, aber befreit, also kein Grund. -/
theorem widerruf_befreit : fortbildungWiderrufsgrundFestgestellt true true = false ∧
    fortbildungWiderrufsgrundFestgestellt true false = true := by
  decide

end AustrianLawLean.TirBergwachtG.Bestellung
