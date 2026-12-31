import AustrianLawLean.TirBergwachtG.Bestellung

/-!
# Tiroler Bergwachtgesetz 2003: vorläufige Sicherheit, Barauslagen, Wahlanfechtung (§§ 5, 24, 28)

Keine Rechtsauskunft. Siehe README.

Fassung: Tiroler Bergwachtgesetz 2003, Gesetzesnummer `20000267`, RIS, geltende Fassung am 31. Dezember 2026: § 5 (`LTI40009542`, seit 1. Jänner 2003), § 24 (`LTI40034805`, seit 1. Jänner 2014), § 28 (`LTI40035629`, seit 1. Jänner 2014).

Frühere Fassungen der beiden letzten Paragraphen (bis 31. Dezember 2013) sind nicht geprüft; für Daten vor dem 1. Jänner 2014 liefern die Funktionen für § 24 und § 28 deshalb `offen`.

Wortlaut (Auszug, Fassung vom 31. Dezember 2026):
* § 5 Abs 4: „bis zum Betrag von 180,– Euro festzusetzen und einzuheben“
* § 5 Abs 5: „wird frei, wenn innerhalb von drei Monaten nach dem Erlag kein Straferkenntnis (keine Strafverfügung) ergangen ist oder wenn das Verfahren eingestellt wird.“
* § 24 Abs 2: „Ansprüche nach Abs. 1 sind bei sonstigem Verlust binnen zwei Monaten nach ihrer Entstehung“
* § 28 Abs 1: „Der Antrag muss binnen einer Woche nach der Durchführung der Wahl bei der Landesregierung eingebracht werden.“

## Rechtsprechung

Keine Rechtssätze zu § 5, § 24 oder § 28 gefunden (RIS-Abfrage mit ‚BergwachtG Tir 2003‘ bei Vwgh, Lvwg, Vfgh, Justiz am 31. Dezember 2026; nach den Paragraphennummern einzeln wurde nicht gesucht).

## Annahmen (Lesarten)

* § 5 Abs 4 nennt die Fälle lit a und lit b ohne Verknüpfung („und“ oder „oder“ steht nicht im Text). Das Modell rechnet beide Lesarten: kumulativ (lit a und lit b) und alternativ (lit a oder lit b). Stimmen beide überein, gibt es das Ergebnis; weichen sie ab, ist es `offen`. So bleibt die Frage im Ergebnis sichtbar und nicht im Code entschieden.
* § 5 Abs 5 „innerhalb von drei Monaten nach dem Erlag“: Das Ende der Frist ist der entsprechende Tag drei Monate später (§ 902 Abs 2 ABGB, Lesart).
* § 5 Abs 4 „soll“ (Wert der Beschlagnahme) ist Ordnungsvorschrift; das Modell macht daraus keinen Ausschluss.
* § 24 Abs 2 „binnen zwei Monaten nach ihrer Entstehung“: Die Frist endet wie in § 5 Abs 5 (Lesart).
* § 28 Abs 1 „binnen einer Woche nach der Durchführung der Wahl“: Die Frist endet sieben Tage nach dem Wahltag; der Wahltag zählt nicht mit (Lesart).

## Geltungsbeginn

§ 5 gilt in dieser Fassung seit 1. Jänner 2003 (keine Änderung im RIS-Stand). Für § 24 Abs 2 und § 28 Abs 1 liefern die Funktionen für Daten vor dem 1. Jänner 2014 `offen`. Fristen, deren Lauf den Zeitraum vom 22. März bis 30. April 2020 berührt, sind `offen` (COVID-19-VwBG; Hemmung nicht gerechnet, siehe `covidBeruehrt`).

## Fristen

Alle Fristen rechnen über `Grundlagen/Fristende` mit der Regel `r`. Die Verschiebung eines Endes auf den nächsten Werktag nach § 33 Abs 2 AVG ist ein Parameter (für eine Landesbehörde ist die Anwendung des AVG nicht im Text dieses Gesetzes festgelegt; Lesart). Ein Ende an einem Samstag, Sonntag, Feiertag oder Karfreitag ist zwischen dem gerechneten und dem verschobenen Tag `offen`.

## Nicht modelliert

* @nicht-modelliert 20000267/p5/abs1: Anhalten, Identitätsfeststellung und Anzeige durch den Bergwächter (Verhaltensregel).
* @nicht-modelliert 20000267/p5/abs2: Festnahme und Vorführung (Verhaltensregel; die Voraussetzungen sind nicht als Rechnung gebaut).
* @nicht-modelliert 20000267/p5/abs3: Übergabe an die Behörde und Schonung der festgenommenen Person.
* @nicht-modelliert 20000267/p5/abs6: Heranziehen der vorläufigen Sicherheit zur Deckung der Geldstrafe.
* Beschlagnahme verwertbarer Sachen, Verfall und Urkunde; die Festsetzung im Einzelfall und die Schulung als Voraussetzung der
  Ermächtigung sind nicht modelliert. Die Bergwachtgesetz-Durchführungsverordnung (LGBl. Nr. 26/2003, Gesetzesnummer 20000277)
  verlangt in § 4 für diese Ermächtigung eine besondere Schulung samt Test; teilnehmen darf, wer die
  Dienstprüfung höchstens fünf Jahre zuvor bestanden hat (sonst eine neue Prüfung) und mindestens ein Jahr Bergwächter war. Ermächtigung, bestimmter Fall und frische Tat sind Eingaben.
* @nicht-modelliert 20000267/p24/abs1: Anspruch auf Barauslagen dem Grunde nach (Einsätze, Aus- und Fortbildung); nur die Frist des Abs 2 ist gerechnet.
* @nicht-modelliert 20000267/p24/abs2/satz2: Subsidiarität des Anspruchs gegenüber anderen Vorschriften.
* @nicht-modelliert 20000267/p24/abs3: Entscheidung über Ansprüche mit Bescheid.
* @nicht-modelliert 20000267/p24/abs4: Aufwandsentschädigung der Landes-, Bezirks- und Einsatzstellenleiter (Festsetzung nach dem Zeitaufwand).
* @nicht-modelliert 20000267/p28/abs1/satz1: Mitteilung des Wahlergebnisses an die Landesregierung (Pflicht ohne Frist).
* @nicht-modelliert 20000267/p28/abs1/satz2: Ungültigerklärung auf Antrag: erwiesene Rechtswidrigkeit des Wahlverfahrens und Einfluss auf das Ergebnis (Tatbestand, kein Rechenschritt).
* @nicht-modelliert 20000267/p28/abs2: Aufhebung der Beschlüsse von Organen durch die Landesregierung (Wertung über Gesetzmäßigkeit).
* @nicht-modelliert 20000267/p28/abs3: Fristsetzung und Ersatzvornahme durch die Landesregierung (Wertung über Erforderlichkeit).
* @nicht-modelliert 20000267/p28/abs4: Enthebung vom Amt bei Gesetzesverletzung oder erheblicher Schädigung des Ansehens (Wertung).
* @nicht-modelliert 20000267/p28/abs5: keine aufschiebende Wirkung der Beschwerde (Verfahrensregel).
* Die Organe der Tiroler Bergwacht und ihre Unvereinbarkeiten (§§ 9 bis 22, insbesondere § 14 Abs 5, § 16 Abs 4 und § 18 Abs 4 mit der Ausnahme für Innsbruck-Stadt) liegen außerhalb dieser Datei.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 5, 24, 28 Tir. Bergwachtgesetz 2003 | `vorlaeufigeSicherheitErmaechtigung`, `sicherheitFrei`, `barauslagenGeltendmachen`, `amtsAufhebungMoeglich`

namespace AustrianLawLean.TirBergwachtG.Befugnisse

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung Grundlagen.Fristende
open AustrianLawLean.TirBergwachtG.Bestellung

/-- Das Datum, ab dem die Fassung von § 5 gilt. -/
def seit2003 : Datum := ⟨2003, 1, 1⟩

/-- Das Datum, ab dem die Fassung von § 24 und § 28 gilt. -/
def seit2014 : Datum := ⟨2014, 1, 1⟩

/-- Die Lage einer betretenen Person nach § 5 Abs 4. Alle Felder außer dem Verdacht (Wertung, lit b) sind Tatsachen. -/
structure Betretene where
  /-- § 5 Abs 4 Satz 1: die Bezirksverwaltungsbehörde hat diesen Bergwächter ermächtigt (besonders geschulte Bergwächter). -/
  ermaechtigt : Bool
  /-- § 5 Abs 4 Satz 1: die Verwaltungsübertretung gehört zu den von der Behörde bestimmten Fällen. -/
  fallBestimmt : Bool
  /-- § 5 Abs 4 Satz 1: die Person wird auf frischer Tat betreten. -/
  frischeTat : Bool
  /-- § 5 Abs 4 lit a: der Betretene ist dem Bergwächter unbekannt. -/
  unbekannt : Bool
  /-- § 5 Abs 4 lit a: er weist sich nicht aus. -/
  weistSichNichtAus : Bool
  /-- § 5 Abs 4 lit a: seine Identität ist auch sonst nicht sofort feststellbar. -/
  identitaetNichtSofortFeststellbar : Bool
  /-- § 5 Abs 4 lit b: begründeter Verdacht, dass er sich der Strafverfolgung entziehen werde. -/
  fluchtVerdacht : Wertung := .offen

/-- § 5 Abs 4: darf der Bergwächter eine vorläufige Sicherheit festsetzen und einheben? Ohne Ermächtigung, bestimmten Fall oder
Betretung auf frischer Tat ist es `nein`. Sonst entscheiden lit a und lit b, die der Text nicht verknüpft: `ja` oder `nein`, wenn
kumulative und alternative Lesart übereinstimmen, sonst `offen` (Lesart, siehe Kopf).
    * @key 20000267/p5/abs4 -/
def vorlaeufigeSicherheitErmaechtigung (p : Betretene) : Wertung :=
  let a := ofBool (p.unbekannt && p.weistSichNichtAus && p.identitaetNichtSofortFeststellbar)
  let kumulativ := und a p.fluchtVerdacht
  let alternativ := oder a p.fluchtVerdacht
  if !(p.ermaechtigt && p.fallBestimmt && p.frischeTat) then .nein
  else if kumulativ = alternativ then kumulativ else .offen

/-- § 5 Abs 4 erster Satz: „bis zum Betrag von 180,– Euro“, in Cent. -/
def hoechstbetragCent : Nat := 18000

/-- § 5 Abs 4 erster Satz: die vorläufige Sicherheit darf höchstens 180 Euro betragen (Beträge in Cent). Feststehend, daher `ja` oder `nein`.
    * @key 20000267/p5/abs4 -/
def betragZulaessig (cent : Nat) : Wertung :=
  if cent ≤ hoechstbetragCent then .ja else .nein

/-- § 5 Abs 5: wird die vorläufige Sicherheit frei? `straferkenntnisAm`: Tag eines Straferkenntnisses oder einer Strafverfügung (`none`, wenn
keines ergangen ist; ein Tag nach dem heutigen Tag ist unmöglich und ergibt `offen`). Ergeht es innerhalb der drei Monate, bleibt sie gebunden
(`nein`); ergeht es später oder gar nicht, wird sie frei, sobald die drei Monate um sind (`ja`); zwischen dem gerechneten und dem verschobenen
Ende `offen`. Eine Einstellung gibt sie jederzeit frei. Alles gilt nur, soweit die Sicherheit nicht nach § 5 Abs 4 verfallen ist; den Verfall
prüft die Funktion nicht.
    * @key 20000267/p5/abs5 -/
def sicherheitFrei (r : Regel) (erlag heute : Datum) (straferkenntnisAm : Option Datum) (eingestellt : Bool) : Wertung :=
  let ende := monatsEnde r erlag 3
  if !zaehlbar erlag || !Datum.le seit2003 erlag then .offen
  else if eingestellt then .ja
  else match straferkenntnisAm with
    | some d => if Datum.le d heute then Wertung.nicht (ende.rechtzeitig d.toTag) else .offen
    | none => Wertung.nicht (ende.rechtzeitig heute.toTag)

/-- § 24 Abs 2 Satz 1: Barauslagen sind bei sonstigem Verlust binnen zwei Monaten nach ihrer Entstehung geltend zu machen. Ergebnis für den
Tag `tag` der Geltendmachung: `ja`, wenn rechtzeitig; `nein`, wenn verloren; `offen` zwischen dem gerechneten und dem verschobenen Ende
oder vor 1. Jänner 2014 (ungeprüfte Fassung). Der Adressat (Einsatzstellen- oder Bezirksleiter) und die Schriftform werden nicht geprüft.
    * @key 20000267/p24/abs2/satz1 -/
def barauslagenGeltendmachen (r : Regel) (entstanden tag : Datum) : Wertung :=
  if !zaehlbar entstanden || !Datum.le seit2014 entstanden || Datum.lt tag entstanden then .offen
  else (monatsEnde r entstanden 2).rechtzeitig tag.toTag

/-- § 28 Abs 1, vierter Satz: eine Aufhebung der Wahl von Amts wegen ist nach zwei Monaten nach der Mitteilung des Ergebnisses an die
Landesregierung nicht mehr zulässig. `ja`: die Frist läuft noch, die Aufhebung von Amts wegen ist zeitlich noch möglich (ob die übrigen
Voraussetzungen vorliegen, ist nicht geprüft); `nein`: die Frist ist vorbei; `offen` zwischen gerechnetem und verschobenem Ende.
    * @key 20000267/p28/abs1/satz4 -/
def amtsAufhebungMoeglich (r : Regel) (mitteilung heute : Datum) : Wertung :=
  if !zaehlbar mitteilung || !Datum.le seit2014 mitteilung || Datum.lt heute mitteilung then .offen
  else (monatsEnde r mitteilung 2).rechtzeitig heute.toTag

/-- § 28 Abs 1, dritter Satz: der Antrag auf Ungültigerklärung muss binnen einer Woche nach der Wahl eingebracht werden. Das Ende ist der
siebte Tag nach dem Wahltag, verschoben nach der Regel `r`; `tag` ist der Tag, an dem der Antrag einlangt oder, wenn der Postlauf nicht zählt, aufgegeben wird
(Annahme). `ja`: rechtzeitig, `nein`: verspätet, `offen` zwischen gerechnetem und
verschobenem Ende.
    * @key 20000267/p28/abs1/satz3 -/
def wahlAntragRechtzeitig (r : Regel) (wahl tag : Datum) : Wertung :=
  if !zaehlbar wahl || !Datum.le seit2014 wahl || Datum.lt tag wahl then .offen
  else (fristMitCovid wahl (fristEnde r (wahl.plusTage 7).toTag)).rechtzeitig tag.toTag

/-- Vor dem auslösenden Tag gibt es keine Fristantwort. -/
theorem tirbg_vor_fristbeginn_offen :
    barauslagenGeltendmachen Regel.avg33 ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ = .offen ∧
    barauslagenGeltendmachen Regel.avg33 ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ = .ja ∧
    amtsAufhebungMoeglich Regel.avg33 ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ = .offen ∧
    amtsAufhebungMoeglich Regel.avg33 ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ = .ja ∧
    wahlAntragRechtzeitig Regel.avg33 ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = .offen ∧
    wahlAntragRechtzeitig Regel.avg33 ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja := by
  decide +kernel

/-- Ist die Person bekannt (lit a fehlt) und der Verdacht sicher nicht begründet, gibt es keine Ermächtigung. -/
theorem keine_lit_nein (p : Betretene) (h1 : p.unbekannt = false) (h2 : p.fluchtVerdacht = .nein) :
    vorlaeufigeSicherheitErmaechtigung p = .nein := by
  simp [vorlaeufigeSicherheitErmaechtigung, h1, h2, und, oder, ofBool]

/-- Fehlt die Ermächtigung, der bestimmte Fall oder die frische Tat, gibt es keine vorläufige Sicherheit; mit allen dreien und
lit a und b gibt es sie. -/
theorem tirbg_drei_voraussetzungen :
    vorlaeufigeSicherheitErmaechtigung ⟨true, true, true, true, true, true, .ja⟩ = .ja ∧
    vorlaeufigeSicherheitErmaechtigung ⟨false, true, true, true, true, true, .ja⟩ = .nein ∧
    vorlaeufigeSicherheitErmaechtigung ⟨true, false, true, true, true, true, .ja⟩ = .nein ∧
    vorlaeufigeSicherheitErmaechtigung ⟨true, true, false, true, true, true, .ja⟩ = .nein ∧
    vorlaeufigeSicherheitErmaechtigung ⟨true, true, true, true, true, true, .offen⟩ = .offen := by decide

/-- Wenn lit a fehlt, aber der Verdacht sicher besteht, weichen die beiden Lesarten ab: Das Ergebnis ist `offen`. -/
theorem tirbg_lesarten_weichen_ab (p : Betretene) (h1 : p.unbekannt = false) (he : p.ermaechtigt = true)
    (hf : p.fallBestimmt = true) (ht : p.frischeTat = true) :
    vorlaeufigeSicherheitErmaechtigung { p with fluchtVerdacht := .ja } = .offen := by
  simp [vorlaeufigeSicherheitErmaechtigung, h1, he, hf, ht, und, oder, ofBool]

/-- Die Obergrenze von 180 Euro ist genau: 180 Euro ist zulässig, ein Cent mehr nicht. -/
theorem tirbg_betrag_grenze : betragZulaessig 18000 = .ja ∧ betragZulaessig 18001 = .nein := by
  decide

/-- Der Betrag ist nie `offen`: Die Obergrenze ist eine Tatsache. -/
theorem betrag_nie_offen (c : Nat) : betragZulaessig c ≠ .offen := by
  unfold betragZulaessig
  split <;> decide

/-- Beispiel für § 5 Abs 5 (Regel `avg33`): erlegt am 15. Jänner 2026, drei Monate bis 15. April 2026 (ein Mittwoch, kein Feiertag).
Am 14. April ist sie noch gebunden, am 16. April frei, ohne Straferkenntnis; ein Straferkenntnis am 1. März bindet sie. -/
theorem sicherheit_drei_monate :
    sicherheitFrei Regel.avg33 ⟨2026, 1, 15⟩ ⟨2026, 4, 14⟩ none false = .nein ∧
    sicherheitFrei Regel.avg33 ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ none false = .ja ∧
    sicherheitFrei Regel.avg33 ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ (some ⟨2026, 3, 1⟩) false = .nein ∧
    sicherheitFrei Regel.avg33 ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ none true = .ja := by
  decide +kernel

/-- Beispiel für § 24 Abs 2 (Regel `avg33`): Entstehung am 10. März 2026, Ende zwei Monate später am 10. Mai 2026 (ein Sonntag). Der
Montag, 11. Mai, ist das verschobene Ende: am 10. Mai rechtzeitig, am 11. Mai `offen`, am 12. Mai verloren. -/
theorem barauslagen_sonntag :
    barauslagenGeltendmachen Regel.avg33 ⟨2026, 3, 10⟩ ⟨2026, 5, 8⟩ = .ja ∧
    barauslagenGeltendmachen Regel.avg33 ⟨2026, 3, 10⟩ ⟨2026, 5, 10⟩ = .ja ∧
    barauslagenGeltendmachen Regel.avg33 ⟨2026, 3, 10⟩ ⟨2026, 5, 11⟩ = .offen ∧
    barauslagenGeltendmachen Regel.avg33 ⟨2026, 3, 10⟩ ⟨2026, 5, 12⟩ = .nein := by
  decide +kernel

/-- Beispiel für § 28 Abs 1, dritter Satz (Regel `avg33`): Wahl am 1. März 2026, das gerechnete Ende ist der 8. März (ein Sonntag). Der
Montag, 9. März, ist das verschobene Ende: am 6. März `ja`, am 9. März `offen`, am 10. März `nein`. -/
theorem wahl_antrag_woche :
    wahlAntragRechtzeitig Regel.avg33 ⟨2026, 3, 1⟩ ⟨2026, 3, 6⟩ = .ja ∧
    wahlAntragRechtzeitig Regel.avg33 ⟨2026, 3, 1⟩ ⟨2026, 3, 9⟩ = .offen ∧
    wahlAntragRechtzeitig Regel.avg33 ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ = .nein := by
  decide +kernel

/-- Beispiel für § 28 Abs 1 vierter Satz: Mitteilung am 10. März 2026, die zwei Monate enden am 10. Mai 2026 (ein Sonntag). -/
example : amtsAufhebungMoeglich Regel.avg33 ⟨2026, 3, 10⟩ ⟨2026, 5, 8⟩ = .ja ∧
    amtsAufhebungMoeglich Regel.avg33 ⟨2026, 3, 10⟩ ⟨2026, 5, 12⟩ = .nein := by decide +kernel

/-- Die Fassung seit 2014 und die Woche für den Wahlantrag (Wahl am Mittwoch, 4. März 2026). -/
theorem tirbg_grenzen_2014_und_woche :
    barauslagenGeltendmachen Regel.avg33 ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ = .offen ∧
    barauslagenGeltendmachen Regel.avg33 ⟨2014, 1, 1⟩ ⟨2014, 1, 2⟩ = .ja ∧
    amtsAufhebungMoeglich Regel.avg33 ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ = .offen ∧
    amtsAufhebungMoeglich Regel.avg33 ⟨2014, 1, 1⟩ ⟨2014, 1, 2⟩ = .ja ∧
    wahlAntragRechtzeitig Regel.avg33 ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ = .offen ∧
    wahlAntragRechtzeitig Regel.avg33 ⟨2014, 1, 1⟩ ⟨2014, 1, 2⟩ = .ja ∧
    wahlAntragRechtzeitig Regel.avg33 ⟨2026, 3, 4⟩ ⟨2026, 3, 11⟩ = .ja := by decide +kernel

end AustrianLawLean.TirBergwachtG.Befugnisse
