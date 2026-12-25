import AustrianLawLean.GenG.Aufloesung
import AustrianLawLean.ABGB.VerjaehrungKlage

/-!
# Nachschüsse, Austritt und Übertragung des Anteils (§§ 2, 76 bis 80, 82 bis 84 GenG)

Fassung: RIS, Genossenschaftsgesetz (Gesetzesnummer `10001680`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 2 (`NOR40263645`), § 76 (`NOR40263651`), § 77 (`NOR12019939`), § 78 (`NOR40263652`), § 80 (`NOR12019942`),
§ 82 (`NOR12019944`), § 83 (`NOR12019945`), § 84 (`NOR12019946`), § 94b (`NOR40014548`), § 94n (`NOR40263656`), Art. 3 § 2 (`NOR12160138`), Art. 3 § 3 (`NOR12160139`), Art. 11 § 1 (`NOR40098054`).

* **Den Gläubigern** der Genossenschaft haften die Mitglieder nicht. Nur im Konkurs oder in der Liquidation müssen sie der Genossenschaft Geld geben: zuerst die Einlage, die sie noch schulden, dann einen Nachschuss.
* **Der Nachschuss** ist höchstens so hoch wie die Geschäftsanteile, wenn der Vertrag nichts anderes sagt. Seit 2025 kann der Vertrag ihn auch senken oder ganz ausschließen.
* **Wer austritt,** haftet noch drei Jahre, höchstens für die Schulden in der Bilanz des Jahres, in dem er ausgeschieden ist.
* **Kündigen** kann man zum Ende des Geschäftsjahrs, mindestens vier Wochen vorher.
* **Übertragen** kann man den Anteil, wenn der Vorstand zustimmt.
* **Ist die Hälfte der Einzahlungen verloren,** muss der Vorstand sofort eine Generalversammlung einberufen.

Zum Vergleich mit früher dienen § 2 (`NOR12019861`, `NOR40014545`), § 76 (`NOR12019938`), § 78 (`NOR12019940`, `NOR40078742`) und § 86a (`NOR12019949`). Bis 2024 durfte nur ein Konsumverein die Haftung auf den Geschäftsanteil beschränken.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 2 und 53 bis 84 (Justiz, VwGH, VfGH), gelesen als Rechtssätze.

* **OGH RS0134481** (6 Ob 246/22b): Bis 2024 konnte der Vertrag die Haftung nicht unter das Maß des § 76 senken, auch nicht für bloß investierende Mitglieder (`regelZulaessig`). Seit 2025 steht im Gesetz das Gegenteil.
* **OGH RS0121867** (8 Ob 8/07w): Fällt ein Mitglied aus, zahlen die anderen im Konkurs mehr, aber nie über ihren Höchstbetrag (`geng_nachschuss_hoechstens`). Ergangen zur Genossenschaftskonkursverordnung.
* **OGH RS0059911** (1 Ob 270/67): Der Vertrag kann ausschließen, dass Erben den Anteil übertragen (`Vertragsregel.ausgeschlossen`).
* **OGH RS0059301** (7 Ob 105/75): Eine Kündigung durch die Genossenschaft sieht das Gesetz nicht vor. Sie kann ein Mitglied nur nach dem Vertrag ausschließen (`GenG.Errichtung.Klausel`).

**Materialien** (2622 BlgNR XXVII. GP, Ausschussbericht zu BGBl. I Nr. 133/2024): Forderungen der Gläubiger »können nicht direkt gegen die Mitglieder geltend gemacht werden«. Auch bestehende Genossenschaften können die Haftung senken; »dabei wird § 33a GenG zu beachten sein«. Der neue Ausdruck Nachschusspflicht in § 78 ändert inhaltlich nichts.

## Befunde

* **Vergisst die Genossenschaft den Eintrag, verjährt nichts** (`geng_nachhaftung_eintrag`): Die drei Jahre beginnen nicht mit dem Austritt, sondern mit seiner Eintragung in das Register der Mitglieder.
* **Wer zu spät kündigt, bleibt ein ganzes Jahr länger dabei** (`geng_austritt`): Bei einem Geschäftsjahr bis 31. Dezember ist der 3. Dezember der letzte Tag.

## Spannungen

* **Haftung unter dem gesetzlichen Maß.** Wortlaut des § 76 seit 2025: „Im Genossenschaftsvertrag kann ein höherer Haftungsbetrag festgesetzt oder die Nachschusspflicht eingeschränkt oder ausgeschlossen werden.“ Rechtsprechung: OGH RS0134481 »Eine Reduktion der Haftung unter die Grenzen des § 76 GenG durch die Satzung kommt auch für (bloß) investierende Mitglieder iSd § 5a Abs 2 Z 1 GenG nicht in Betracht«. Modell: Der Rechtssatz gilt für den alten Text, bis 31. Dezember 2024.

## Auslegung

* **§ 76 Satz 1 und 2:** ‚Darüber hinaus‘ heißt: zuerst die offene Einlage, dann der Nachschuss.
* **§ 77:** Es zählt der Tag, an dem die Kündigung bei der Genossenschaft ankommt. Der Vertrag kann eine längere, aber keine kürzere Frist vorsehen. Das nächste Geschäftsjahr dauert zwölf Monate.
* **§ 78 Abs 1:** Die Verjährung richtet sich nach dem Tag der Klage. Freie Tage und die 40 Tage im Frühjahr 2020 rechnet `ABGB.VerjaehrungKlage`.
* **§ 78 Abs 2:** Die Grenze gilt hier für das einzelne Mitglied. Ob sie auch für alle Ausgeschiedenen zusammen gilt, sagt der Text nicht.
* **§ 82:** Ob nur haftet, wer schuldhaft zu früh auszahlt, sagt der Text nicht. Ohne Verschulden ist das Ergebnis `offen`. Den Aufsichtsrat nennt § 82 nicht.
* **§ 84 Abs 1:** Verloren ist, was vom Vermögen nach Abzug der Schulden auf die Einzahlungen fehlt. Reserven fangen Verluste also zuerst auf.

## Zeitlicher Bereich

`errichtbar` und `regelZulaessig` rechnen ab 1. August 1989, `glaeubigerGegenMitglied` und `zahlung` ab 1. Jänner 2025, `verjaehrt` für Eintragungen seit 18. August 2006; davor kein Ergebnis. Die übrigen Funktionen haben kein Datum und geben den heutigen Text wieder, der in diesen Teilen seit 1989 gilt; die Grenze nach der Bilanz (`nachschussNachAusscheiden`) gilt erst seit 18. August 2006.

## Nicht modelliert

* @nicht-modelliert p84/abs2: aufgehoben seit 1983.
* @nicht-modelliert p94n/t1/satz3: Aufhebung der §§ 53 bis 60, die nur Genossenschaften mit unbeschränkter Haftung betrafen.
* @nicht-modelliert p94b/t1: Umstellung der Beträge auf Euro im Jahr 2002.
* @nicht-modelliert art3p2/abs1: Frist bis 30. Juni 1975, um alte Verträge anzupassen.
* @nicht-modelliert art3p2/abs2: Nachfrist und Auflösung, wenn das unterblieb.
* @nicht-modelliert art3p3/t1: Mitglieder, die vor Juli 1974 ausgeschieden sind.
* @nicht-modelliert art11p1/t1: Hinweis auf umgesetzte Richtlinien.
* Wie der Fehlbetrag im Konkurs auf die Mitglieder verteilt wird (Genossenschaftsinsolvenzgesetz), Tod und Ausschluss eines Mitglieds, Pfändung des Anteils, Beitritt des Erwerbers (§ 3 Abs 2), ein Rumpfgeschäftsjahr.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 76 bis 80, 82 bis 84 und 94n GenG, OGH RS0134481, RS0121867, RS0059911, RS0059301 (keine Haftung gegenüber Gläubigern, offene Einlage und Nachschuss in Konkurs und Liquidation, Ausschluss der Nachschusspflicht seit 2025, Kündigung zum Ende des Geschäftsjahrs, drei Jahre Nachhaftung, Ersatz verfrühter Auszahlungen, Übertragung des Anteils, Verlust der halben Einzahlungen) | `geng_haftungsarten`, `geng_nachschuss_regeln`, `geng_nachschuss_zahlung`, `geng_nachschuss_wie_bisher`, `geng_nachschuss_hoechstens`, `geng_austritt`, `geng_nachhaftung`, `geng_nachhaftung_eintrag`, `geng_verfruehte_zahlung`, `geng_uebertragung`, `geng_halber_verlust`

namespace AustrianLawLean.GenG.Nachschuss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.PSG.Aenderung (erlaubtWenn)
open AustrianLawLean.GenG.Rechnungswesen (seit)
open AustrianLawLean.GenG.Genossenschaft (Regel nachschussHoechstbetrag hoechstbetrag zahlungspflicht)
open AustrianLawLean.GenG.Errichtung (kuendigungRechtzeitig auszahlungErlaubt)

/-! ## Arten der Haftung (§ 2) -/

/-- Beginn der Fassung ohne unbeschränkte Haftung und mit frei gestaltbarer Nachschusspflicht. -/
def reformAb : Datum := ⟨2025, 1, 1⟩

/-- Wofür die Mitglieder einstehen. -/
inductive Haftungsart where
  /-- Mit dem ganzen Vermögen. -/
  | unbeschraenkt
  /-- Mit dem Geschäftsanteil und einem Nachschuss bis zu einem Höchstbetrag. -/
  | beschraenkt
  /-- Nur mit dem Geschäftsanteil. -/
  | nurGeschaeftsanteil
  deriving DecidableEq, Repr

/-- **§ 2 Satz 1 (bis 2024: § 2 Abs 1 und 3, § 86a) mit § 94n:** Kann am Tag `tag` eine Genossenschaft mit dieser Haftung errichtet werden?
    `konsumverein`: Sie ist ein Konsumverein, der die Voraussetzungen des früheren § 2 Abs 3 erfüllt. Vor August 1989 kein Ergebnis.
    * @key p2/t1/satz1
    * @key p94n/t1/satz1
    * @key p94n/t1/satz4 -/
def errichtbar (tag : KalenderTag) (konsumverein : Wertung) (a : Haftungsart) : Option Ausgang :=
  seit ⟨1989, 8, 1⟩ tag (match a with
    | .beschraenkt => .besteht
    | .unbeschraenkt => if Datum.lt tag.1 reformAb then .besteht else .ausgeschlossen
    | .nurGeschaeftsanteil => if Datum.lt tag.1 reformAb then erlaubtWenn konsumverein else .besteht)

/-- **§ 2 Satz 2:** Kann ein Gläubiger der Genossenschaft sein Geld von einem Mitglied verlangen? Vor 2025 kein Ergebnis.
    * @key p2/t1/satz2 -/
def glaeubigerGegenMitglied (tag : KalenderTag) : Option Ausgang := seit reformAb tag .ausgeschlossen

/-! ## Einlage und Nachschuss (§ 76) -/

/-- **§ 76 Satz 2 bis 4, OGH RS0134481:** Darf der Vertrag am Tag `tag` diese Regel über den Nachschuss vorsehen? Bis 2024 durfte er das gesetzliche Maß nur erhöhen; ganz ausschließen konnte den Nachschuss nur ein Konsumverein.
    * @key p76/t1/satz2
    * @key p76/t1/satz4 -/
def regelZulaessig (tag : KalenderTag) (konsumverein : Wertung) (anteilsbetrag : Nat) (r : Regel) : Option Ausgang :=
  seit ⟨1989, 8, 1⟩ tag (
    if Datum.le reformAb tag.1 then .besteht
    else match r with
      | .standard => .besteht
      | .ausgeschlossen => erlaubtWenn konsumverein
      | .betragJeAnteil b => if anteilsbetrag ≤ b then .besteht else .ausgeschlossen)

/-- Was ein Mitglied zahlen muss, in Cent. -/
structure Zahlung where
  /-- Auf die Einlage, die es noch schuldet. -/
  einlage : Nat
  /-- Darüber hinaus. -/
  nachschuss : Nat
  deriving DecidableEq, Repr

/-- **§ 2 Satz 3 und § 76 Satz 1 bis 3:** Was muss das Mitglied zahlen (Cent), wenn auf es der Fehlbetrag `bedarf` entfällt? Zuerst die offene Einlage, dann den Nachschuss bis zum Höchstbetrag. Vor 2025 kein Ergebnis.
    * @key p2/t1/satz3
    * @key p76/t1/satz1
    * @key p76/t1/satz2
    * @key p76/t1/satz3 -/
def zahlung (tag : KalenderTag) (konkursOderLiquidation : Bool) (bedarf offeneEinlage anteile anteilsbetrag : Nat) (r : Regel) : Option Zahlung :=
  seit reformAb tag (
    if konkursOderLiquidation then ⟨min bedarf offeneEinlage, min (bedarf - offeneEinlage) (nachschussHoechstbetrag anteile anteilsbetrag r)⟩
    else ⟨0, 0⟩)

/-! ## Austritt (§ 77) -/

/-- Der letzte Tag des folgenden Geschäftsjahrs, wenn das laufende am Tag `ende` endet. -/
def naechstesEnde (ende : KalenderTag) : Datum := (ende.1.folgetag.plusJahre 1).vortag

/-- **§ 77 Abs 1 und 2:** Mit welchem Tag wirkt eine Kündigung, die am Tag `kuendigung` ankommt? `ende` ist der letzte Tag des laufenden Geschäftsjahrs, `vertragWochen` eine längere Frist im Vertrag (sonst 0).
    Liegt die Kündigung nicht in diesem Geschäftsjahr oder reicht auch das nächste nicht: kein Ergebnis.
    * @key p77/abs1
    * @key p77/abs2 -/
def austrittZum (ende kuendigung : KalenderTag) (vertragWochen : Nat) : Option Datum :=
  if Datum.lt ende.1 kuendigung.1 || Datum.le (kuendigung.1.plusJahre 1) ende.1 then none
  else
    let abDann := kuendigung.1.plusTage (7 * vertragWochen)
    if kuendigungRechtzeitig ende kuendigung && Datum.le abDann ende.1 then some ende.1
    else if Datum.le abDann (naechstesEnde ende) then some (naechstesEnde ende) else none

/-- **§ 77 Abs 3:** Muss die Kündigung sofort in das Register der Mitglieder eingetragen werden?
    * @key p77/abs3 -/
def eintragungNoetig (gekuendigt : Bool) : Ausgang := folgeWenn (ofBool gekuendigt)

/-! ## Nachhaftung (§§ 78, 80) -/

/-- **§ 78 Abs 1 Satz 2:** Wann beginnt die Verjährung? Beim ausgeschiedenen Mitglied mit der Eintragung im Register der Mitglieder, sonst mit der Löschung der Genossenschaft im Firmenbuch. `none`: noch gar nicht.
    * @key p78/abs1/satz2 -/
def verjaehrungsbeginn (ausscheidenEingetragen loeschung : Option KalenderTag) : Option KalenderTag := ausscheidenEingetragen <|> loeschung

/-- **§ 78 Abs 1, § 80:** Ist die Forderung auf den Nachschuss verjährt, wenn am Tag `klage` geklagt wird? Drei Jahre. Das gilt auch für einzelne gekündigte Anteile.
    `hemmungBehauptet`: Es gab etwas, das die Frist anhält oder neu beginnen lässt. Beginn vor dem 18. August 2006: kein Ergebnis.
    * @key p78/abs1/satz1
    * @key p80/t1 -/
def verjaehrt (ausscheidenEingetragen loeschung : Option KalenderTag) (klage : KalenderTag) (hemmungBehauptet : Bool) : Option Wertung :=
  match verjaehrungsbeginn ausscheidenEingetragen loeschung with
  | none => some .nein
  | some b => seit ⟨2006, 8, 18⟩ b (ABGB.VerjaehrungKlage.verjaehrtBeiKlage (argKalender .offen) b.1 (b.1.plusJahre 3) klage.1 hemmungBehauptet)

/-- **§ 78 Abs 2:** Wie viel Nachschuss kann ein Mitglied, das vor der Auflösung ausgeschieden ist, höchstens schulden (Cent)? Nie mehr als alle Schulden in der Bilanz des Jahres, in dem es ausgeschieden ist.
    * @key p78/abs2 -/
def nachschussNachAusscheiden (anteile anteilsbetrag schuldenLautBilanz : Nat) (r : Regel) : Nat := min (nachschussHoechstbetrag anteile anteilsbetrag r) schuldenLautBilanz

/-- **§ 80 mit § 79 Abs 1:** Darf am Tag `tag` ein einzelner Anteil ausgezahlt werden, der zum Tag `ende` gekündigt ist, soweit es auf die Wartezeit ankommt? Wie beim Austritt.
    * @key p80/t1 -/
def einzelnerAnteilAuszahlbar (ende tag : KalenderTag) : Option Ausgang := auszahlungErlaubt ende tag

/-! ## Zu früh ausgezahlt (§ 82) -/

/-- Wer ausgezahlt hat. -/
inductive Zahler where
  | vorstandsmitglied
  | liquidator
  | andere
  deriving DecidableEq, Repr

/-- **§ 82:** Muss diese Person das Ausgezahlte persönlich ersetzen? `auszahlung`: ob die Auszahlung nach §§ 79 bis 81 erlaubt war, etwa aus `auszahlungErlaubt` oder `Aufloesung.verteilungErlaubt`. Mehrere haften jeweils für alles.
    * @key p82/t1 -/
def ersetzt (wer : Zahler) (auszahlung : Option Ausgang) (verschulden : Wertung) : Option Ausgang :=
  auszahlung.map fun a =>
    if wer = .andere ∨ a ≠ .ausgeschlossen then .nichtGeregelt
    else if verschulden = .ja then .besteht else .offen

/-! ## Übertragung (§ 83) -/

/-- Was der Vertrag über die Übertragung von Anteilen sagt. -/
inductive Vertragsregel where
  | nichts
  /-- Der Vorstand muss nicht zustimmen. -/
  | ohneBewilligung
  | ausgeschlossen
  deriving DecidableEq, Repr

/-- **§ 83 Abs 1, OGH RS0059911:** Kann der Anteil übertragen werden, soweit es auf Vertrag und Vorstand ankommt?
    * @key p83/abs1 -/
def uebertragbar (v : Vertragsregel) (vorstandBewilligt : Bool) : Ausgang :=
  match v with
  | .nichts => erlaubtWenn (ofBool vorstandBewilligt)
  | .ohneBewilligung => .besteht
  | .ausgeschlossen => .ausgeschlossen

/-- **§ 83 Abs 2:** Muss das Mitglied, das übertragen hat, den Nachschuss noch leisten? Nur, wenn der Erwerber nicht zahlt und die Forderung nicht verjährt ist.
    * @key p83/abs2 -/
def uebertraegerZahlt (erwerberZahlt verjaehrung : Wertung) : Ausgang := folgeWenn (und (nicht erwerberZahlt) (nicht verjaehrung))

/-! ## Verlust der halben Einzahlungen (§ 84) -/

/-- Wie viel von den Einzahlungen nach der Bilanz verloren ist (Cent). -/
def verloren (eingezahlt vermoegen schulden : Nat) : Nat := eingezahlt - (vermoegen - schulden)

/-- **§ 84 Abs 1:** Muss der Vorstand sofort eine Generalversammlung einberufen und ihr die Lage zeigen? Ohne Einzahlungen kein Ergebnis.
    * @key p84/abs1 -/
def versammlungWegenVerlust (eingezahlt vermoegen schulden : Nat) : Option Ausgang :=
  if eingezahlt = 0 then none else some (folgeWenn (ofBool (decide (eingezahlt ≤ 2 * verloren eingezahlt vermoegen schulden))))

/-! ## Beispiele und Sätze -/

/-- **§ 2:** Seit 2025 gibt es nur noch Genossenschaften mit beschränkter Haftung. Den Nachschuss ausschließen kann seither jede, davor nur ein Konsumverein. -/
theorem geng_haftungsarten :
    errichtbar (kt 2025 1 1) .nein .unbeschraenkt = some .ausgeschlossen ∧ errichtbar (kt 2024 12 31) .nein .unbeschraenkt = some .besteht ∧
    errichtbar (kt 2025 1 1) .nein .nurGeschaeftsanteil = some .besteht ∧ errichtbar (kt 2024 12 31) .nein .nurGeschaeftsanteil = some .ausgeschlossen ∧ errichtbar (kt 2024 12 31) .ja .nurGeschaeftsanteil = some .besteht ∧
    errichtbar (kt 2026 3 2) .nein .beschraenkt = some .besteht ∧ errichtbar (kt 1989 8 1) .nein .beschraenkt = some .besteht ∧ errichtbar (kt 1989 7 31) .nein .beschraenkt = none ∧
    glaeubigerGegenMitglied (kt 2025 1 1) = some .ausgeschlossen ∧ glaeubigerGegenMitglied (kt 2024 12 31) = none := by
  decide

/-- **§ 76 Satz 2 bis 4, OGH RS0134481:** Bei Anteilen zu 100 Euro durfte der Vertrag bis 2024 nicht unter 100 Euro Nachschuss gehen. Seit 2025 darf er es. -/
theorem geng_nachschuss_regeln :
    regelZulaessig (kt 2024 12 31) .nein 10000 .ausgeschlossen = some .ausgeschlossen ∧ regelZulaessig (kt 2025 1 1) .nein 10000 .ausgeschlossen = some .besteht ∧ regelZulaessig (kt 2024 12 31) .ja 10000 .ausgeschlossen = some .besteht ∧
    regelZulaessig (kt 2024 12 31) .nein 10000 (.betragJeAnteil 9999) = some .ausgeschlossen ∧ regelZulaessig (kt 2024 12 31) .nein 10000 (.betragJeAnteil 10000) = some .besteht ∧ regelZulaessig (kt 2025 1 1) .nein 10000 (.betragJeAnteil 9999) = some .besteht ∧
    regelZulaessig (kt 2024 12 31) .nein 10000 .standard = some .besteht ∧ regelZulaessig (kt 1989 8 1) .nein 10000 .standard = some .besteht ∧ regelZulaessig (kt 1989 7 31) .nein 10000 .standard = none := by
  decide

/-- **§§ 2 und 76:** Drei Anteile zu 100 Euro, 50 Euro davon noch offen. Entfallen im Konkurs 200 Euro auf das Mitglied, zahlt es 50 Euro Einlage und 150 Euro Nachschuss. Bei 1.000 Euro sind es 50 und 300 Euro. Ist der Nachschuss ausgeschlossen, bleibt es bei 50 Euro. -/
theorem geng_nachschuss_zahlung :
    zahlung (kt 2026 3 2) true 20000 5000 3 10000 .standard = some ⟨5000, 15000⟩ ∧ zahlung (kt 2026 3 2) true 100000 5000 3 10000 .standard = some ⟨5000, 30000⟩ ∧ zahlung (kt 2026 3 2) true 100000 5000 3 10000 .ausgeschlossen = some ⟨5000, 0⟩ ∧
    zahlung (kt 2026 3 2) true 4000 5000 3 10000 .standard = some ⟨4000, 0⟩ ∧ zahlung (kt 2026 3 2) false 100000 5000 3 10000 .standard = some ⟨0, 0⟩ ∧
    zahlung (kt 2025 1 1) true 100000 5000 3 10000 (.betragJeAnteil 25000) = some ⟨5000, 75000⟩ ∧ zahlung (kt 2024 12 31) true 100000 5000 3 10000 .standard = none := by
  decide

/-- Einlage und Nachschuss zusammen sind für alle Beträge genau die Zahlungspflicht aus `GenG.Genossenschaft`. -/
theorem geng_nachschuss_wie_bisher (tag : KalenderTag) (h : Datum.lt tag.1 reformAb = false) (v : Bool) (bedarf offen anteile betrag : Nat) (r : Regel) :
    (zahlung tag v bedarf offen anteile betrag r).map (fun z => z.einlage + z.nachschuss) = some (zahlungspflicht v bedarf offen anteile betrag r) := by
  cases v <;> simp [zahlung, seit, h, zahlungspflicht, hoechstbetrag]
  omega

/-- **OGH RS0121867:** Auch wenn andere Mitglieder ausfallen und auf dieses Mitglied mehr entfällt, zahlt es nie mehr Nachschuss als seinen Höchstbetrag. -/
theorem geng_nachschuss_hoechstens (tag : KalenderTag) (v : Bool) (bedarf offen anteile betrag : Nat) (r : Regel) (z : Zahlung) (h : zahlung tag v bedarf offen anteile betrag r = some z) :
    z.nachschuss ≤ nachschussHoechstbetrag anteile betrag r := by
  unfold zahlung seit at h
  split at h
  · cases h
  · cases h
    cases v <;> simp <;> omega

/-- **§ 77:** Das Geschäftsjahr endet am 31. Dezember. Kommt die Kündigung am 3. Dezember an, endet die Mitgliedschaft mit dem Jahr, am 4. Dezember erst ein Jahr später. Verlangt der Vertrag 13 Wochen, ist der 1. Oktober der letzte Tag. -/
theorem geng_austritt :
    austrittZum (kt 2026 12 31) (kt 2026 12 3) 0 = some ⟨2026, 12, 31⟩ ∧ austrittZum (kt 2026 12 31) (kt 2026 12 4) 0 = some ⟨2027, 12, 31⟩ ∧ austrittZum (kt 2026 12 31) (kt 2026 12 31) 0 = some ⟨2027, 12, 31⟩ ∧
    austrittZum (kt 2026 12 31) (kt 2026 10 1) 13 = some ⟨2026, 12, 31⟩ ∧ austrittZum (kt 2026 12 31) (kt 2026 10 2) 13 = some ⟨2027, 12, 31⟩ ∧ austrittZum (kt 2026 12 31) (kt 2026 12 4) 2 = some ⟨2027, 12, 31⟩ ∧
    austrittZum (kt 2026 12 31) (kt 2026 12 31) 52 = some ⟨2027, 12, 31⟩ ∧ austrittZum (kt 2026 12 31) (kt 2026 12 31) 53 = none ∧ austrittZum (kt 2026 12 31) (kt 2026 12 25) 53 = some ⟨2027, 12, 31⟩ ∧ austrittZum (kt 2026 12 31) (kt 2026 12 26) 53 = none ∧
    austrittZum (kt 2026 12 31) (kt 2026 1 1) 0 = some ⟨2026, 12, 31⟩ ∧ austrittZum (kt 2026 12 31) (kt 2025 12 31) 0 = none ∧ austrittZum (kt 2026 12 31) (kt 2027 1 1) 0 = none ∧
    naechstesEnde (kt 2027 2 28) = ⟨2028, 2, 29⟩ ∧ eintragungNoetig true = .besteht ∧ eintragungNoetig false = .nichtGeregelt := by
  decide +kernel

/-- **§ 78 Abs 1:** Ist der Austritt am 4. Jänner 2027 (Montag) eingetragen, kann bis Freitag, 4. Jänner 2030 geklagt werden. Wer 1 000 Euro Nachschuss schuldet, zahlt nur 400 Euro, wenn die Genossenschaft im Jahr seines Ausscheidens insgesamt nur so viel Schulden hatte (Abs 2). Endet die Frist an einem Karfreitag wie am 19. April 2030, ist das Ergebnis bis zum Dienstag nach Ostern `offen`. -/
theorem geng_nachhaftung :
    verjaehrt (some (kt 2027 1 4)) none (kt 2030 1 4) false = some .nein ∧ verjaehrt (some (kt 2027 1 4)) none (kt 2030 1 5) false = some .ja ∧ verjaehrt (some (kt 2027 1 4)) none (kt 2030 1 5) true = some .offen ∧
    verjaehrt none (some (kt 2027 1 4)) (kt 2030 1 5) false = some .ja ∧ verjaehrt (some (kt 2027 1 4)) (some (kt 2029 1 4)) (kt 2030 1 5) false = some .ja ∧
    verjaehrt (some (kt 2006 8 18)) none (kt 2026 1 5) false = some .ja ∧ verjaehrt (some (kt 2006 8 17)) none (kt 2026 1 5) false = none ∧
    verjaehrt (some (kt 2027 4 19)) none (kt 2030 4 19) false = some .nein ∧ verjaehrt (some (kt 2027 4 19)) none (kt 2030 4 23) false = some .offen ∧ verjaehrt (some (kt 2027 4 19)) none (kt 2030 4 24) false = some .ja ∧
    nachschussNachAusscheiden 10 10000 40000 .standard = 40000 ∧ nachschussNachAusscheiden 10 10000 400000 .standard = 100000 ∧ nachschussNachAusscheiden 10 10000 40000 .ausgeschlossen = 0 := by
  decide +kernel

/-- **§ 78 Abs 1 Satz 2:** Solange das Ausscheiden nicht im Register steht und die Genossenschaft nicht gelöscht ist, verjährt an keinem Tag etwas. -/
theorem geng_nachhaftung_eintrag (klage : KalenderTag) (h : Bool) : verjaehrt none none klage h = some .nein := rfl

/-- **§§ 80 und 82:** Ein Anteil ist zum 31. Dezember 2026 gekündigt. Zahlt ein Vorstandsmitglied ihn 2027 schuldhaft aus, muss es das Geld ersetzen. Ab 1. Jänner 2028 gilt das nicht mehr. -/
theorem geng_verfruehte_zahlung :
    einzelnerAnteilAuszahlbar (kt 2026 12 31) (kt 2027 12 31) = some .ausgeschlossen ∧ einzelnerAnteilAuszahlbar (kt 2026 12 31) (kt 2028 1 1) = some .nichtGeregelt ∧
    ersetzt .vorstandsmitglied (einzelnerAnteilAuszahlbar (kt 2026 12 31) (kt 2027 12 31)) .ja = some .besteht ∧ ersetzt .vorstandsmitglied (einzelnerAnteilAuszahlbar (kt 2026 12 31) (kt 2028 1 1)) .ja = some .nichtGeregelt ∧
    ersetzt .liquidator (Aufloesung.verteilungErlaubt (kt 2026 3 2) (kt 2027 3 2)) .ja = some .besteht ∧ ersetzt .liquidator (some .ausgeschlossen) .nein = some .offen ∧ ersetzt .liquidator (some .ausgeschlossen) .offen = some .offen ∧
    ersetzt .andere (some .ausgeschlossen) .ja = some .nichtGeregelt ∧ ersetzt .liquidator none .ja = none := by
  decide +kernel

/-- **§ 83:** Ohne Zustimmung des Vorstands geht es nur, wenn der Vertrag es erlaubt. Zahlt der Erwerber den Nachschuss nicht, muss das frühere Mitglied einspringen. -/
theorem geng_uebertragung :
    uebertragbar .nichts true = .besteht ∧ uebertragbar .nichts false = .ausgeschlossen ∧ uebertragbar .ohneBewilligung false = .besteht ∧ uebertragbar .ausgeschlossen true = .ausgeschlossen ∧
    uebertraegerZahlt .nein .nein = .besteht ∧ uebertraegerZahlt .ja .nein = .nichtGeregelt ∧ uebertraegerZahlt .nein .ja = .nichtGeregelt ∧ uebertraegerZahlt .offen .nein = .offen ∧ uebertraegerZahlt .nein .offen = .offen := by
  decide

/-- **§ 84 Abs 1:** 100.000 Euro sind eingezahlt. Bleiben nach den Schulden nur 50.000 Euro, muss der Vorstand sofort einberufen, bei einem Cent mehr noch nicht. -/
theorem geng_halber_verlust :
    versammlungWegenVerlust 10000000 25000000 20000000 = some .besteht ∧ versammlungWegenVerlust 10000000 25000001 20000000 = some .nichtGeregelt ∧ versammlungWegenVerlust 10000000 5000000 20000000 = some .besteht ∧
    versammlungWegenVerlust 0 0 0 = none ∧ versammlungWegenVerlust 1 0 0 = some .besteht ∧ verloren 10000000 5000000 20000000 = 10000000 := by
  decide

end AustrianLawLean.GenG.Nachschuss
