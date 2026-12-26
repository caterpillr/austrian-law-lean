import AustrianLawLean.VersVG.Anzeigepflicht

/-!
# Wenn das Risiko nach Vertragsabschluss steigt (§§ 23 bis 32 und 34a VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 23 (`NOR12026438`), § 24 (`NOR12026439`), § 25 (`NOR12037669`), § 26 (`NOR12026441`), § 27 (`NOR12037670`), § 28 (`NOR12037671`), § 29 (`NOR12026444`), § 30 (`NOR12026445`), § 31 (`NOR12026446`), § 32 (`NOR12026447`), § 34a (`NOR40138458`). Frühere Fassungen: § 25 (`NOR12026440`), § 27 (`NOR12026442`), § 28 (`NOR12026443`), § 34a (`NOR12026450`).

Wer nach dem Abschluss das Risiko erhöht, verletzt den Vertrag. Beispiele: Aus dem Hobby wird ein Gewerbe, eine Garage wird zum Treibstofflager.

* **Selbst erhöht:** Der Versicherer kann kündigen, sofort oder, wenn man nichts dafür kann, mit einem Monat Frist. Passiert etwas, zahlt er nicht, wenn man die Gefahr erkennen musste und sie eine Rolle gespielt hat.
* **Ohne eigenes Zutun erhöht:** Man muss es unverzüglich melden. Der Versicherer kann mit einem Monat Frist kündigen.
* **Nicht gemeldet:** Einen Monat lang bleibt der Schutz trotzdem. Danach zahlt der Versicherer nicht mehr.
* **Kleine, kurze und übliche Änderungen** zählen nicht.
* **Der Versicherer muss sich entscheiden:** Weiß er Bescheid und kündigt einen Monat lang nicht, bleibt er gebunden.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 23 bis 32, 34a (Justiz), dazu Suche in den Entscheidungstexten.

*Was eine Gefahrerhöhung ist*

* **OGH RS0080237** (`ECLI:AT:OGH0002:1977:RS0080237`): »jede objektive, nach Abschluss des Vertrages eingetretene erhebliche Änderung der Umstände«, die den Schaden wahrscheinlicher macht. Was schon bei Abschluss so war, zählt nicht.
* **OGH RS0080412** (`ECLI:AT:OGH0002:1981:RS0080412`): Erhöhende und vermindernde Umstände werden gegeneinander abgewogen.
* **OGH RS0080428** (`ECLI:AT:OGH0002:1962:RS0080428`): Sie setzt »immer einen gewissen Dauerzustand« voraus. Eine einzelne Fahrt mit überladenem Anhänger genügt nicht, jahrelange Wiederholung schon (**OGH RS0080357** (`ECLI:AT:OGH0002:1985:RS0080357`)).
* **OGH RS0080274** (`ECLI:AT:OGH0002:1979:RS0080274`): Wer mit dem defekten Auto nur noch in die Werkstatt fährt, erhöht die Gefahr nicht.
* **OGH RS0130147** (`ECLI:AT:OGH0002:2015:RS0130147`): »Allgemein übliche« Erhöhungen sind mitversichert.

*Eigenes Verhalten*

* **OGH RS0080030** (`ECLI:AT:OGH0002:1975:RS0080030`): Nur eine »willkürlich herbeigeführte Gefahrenerhöhung« macht frei. Man muss sie kennen; gleich steht, wer sie übersieht, obwohl sie ins Auge springt.
* **OGH RS0080126** (`ECLI:AT:OGH0002:1976:RS0080126`): Braucht es dafür erst aufwendige Erhebungen eines Sachverständigen, sprang sie nicht ins Auge.
* **OGH RS0080419** (`ECLI:AT:OGH0002:1950:RS0080419`): Wer eine fremde Gefahr nicht beseitigt, kann sie dadurch selbst ›vornehmen‹.
* **OGH RS0080473** (`ECLI:AT:OGH0002:1991:RS0080473`): Verschulden heißt, dass man »erkennen mußte«, dass der Schaden wahrscheinlicher wird.
* **OGH RS0080195** (`ECLI:AT:OGH0002:1981:RS0080195`): Das Verbot trifft den Kunden selbst; für mitversicherte Personen gilt es nur über § 78.

*Beweis und Folgen*

* **OGH RS0080487** (`ECLI:AT:OGH0002:1962:RS0080487`): Die Erhöhung muss der Versicherer beweisen, fehlendes Verschulden und fehlenden Einfluss der Kunde.
* **OGH RS0080494** (`ECLI:AT:OGH0002:1953:RS0080494`): Dass der Schaden »auch durch einen anderen Umstand verursacht sein kann«, reicht nicht.
* **OGH RS0080159** (`ECLI:AT:OGH0002:1981:RS0080159`): Wer eine fremde Gefahr nicht meldet, verliert den Schutz nur bei Verschulden.
* **OGH RS0111479** (`ECLI:AT:OGH0002:1999:RS0111479`): Vertragliche Pflichten zur Vorbeugung gelten neben dem Gesetz.

*Abweichende Klauseln*

* **OGH RS0130047** (`ECLI:AT:OGH0002:2015:RS0130047`): Vor- und Nachteile werden verglichen. »Zweifel bei der Bewertung der Vor- und Nachteile gehen zu Lasten des Versicherers.«
* **OGH 7 Ob 242/18s** (`ECLI:AT:OGH0002:2019:0070OB00242.18S.0227.000`): Eine Kündigungsklausel bei Gesetzesänderungen ist nichtig, wenn sie nicht auf »erhebliche[…] und nicht vereinbarte[…] Gefahrenerhöhungen beschränkt« ist.

**Materialien:** 1553 BlgNR XVIII. GP zu §§ 21, 25, 28 und zu § 27.

## Befunde

* **Schweigen nützt höchstens einen Monat** (`versvg_gefahr_nicht_gemeldet`).
* **Auch der Versicherer verliert durch Schweigen** (`versvg_gefahr_versicherer_schweigt`): Kündigt er einen Monat nach Kenntnis nicht, muss er für spätere Fälle zahlen, sogar bei verschuldeter Erhöhung.
* **Gesetzesänderungen muss niemand melden** (`versvg_gefahr_gesetzesaenderung`). Dafür hat der Versicherer ein Jahr Zeit zu kündigen.
* **Kleine Klauseln, große Folge** (`versvg_gefahr_klausel`): Im Zweifel gilt eine abweichende Klausel nicht. In einigen Sparten sind die Klauseln frei, etwa beim Transport von Gütern (§§ 186, 187).

## Auslegung

* **Nicht erkannt und nicht zu übersehen:** Ist die Erhöhung nicht ‚willkürlich‘, wird der Versicherer nach der Rechtsprechung nicht schon nach § 25 Abs 1 frei. Das Modell behandelt sie dann wie eine unverschuldete: Es bleibt die Pflicht zur Meldung ab Kenntnis (§ 23 Abs 2).
* **§ 27 Abs 3, „nach einem Jahr“:** Ab wann das Jahr läuft, steht nicht da. Die Materialien nennen das Inkrafttreten der neuen Vorschrift, der Zusammenhang mit Abs 1 spricht für die Kenntnis. Dazwischen ist es `offen`.
* **Monat für die Kündigung:** Es zählt der Tag, an dem sie ankommt. Endet der Monat an einem Samstag, Sonntag oder Feiertag, genügt der nächste Werktag (§ 903 ABGB). Der Monat nach der versäumten Meldung (§ 25 Abs 2, § 28 Abs 1) ist keine Frist für eine Erklärung und verschiebt sich nicht.
* **Einfluss:** wie bei der Anzeigepflicht (`VersVG.Anzeigepflicht`): Einfluss auf den Eintritt heißt keine Leistung, Einfluss nur auf den Umfang heißt Leistung im Übrigen.
* **§ 26** nennt nur §§ 23 bis 25. Für Erhöhungen ohne eigenes Zutun bringt er daher nichts.

## Zeitlicher Bereich

Versicherungsfälle ab dem 6. April 1959, davor kein Ergebnis. Seit 1995 zahlt der Versicherer anteilig, wenn die Erhöhung nur den Umfang beeinflusst hat, und § 27 kennt den Abs 3. Beides steht nicht in der Liste des § 191b Abs 2 und gilt darum auch für ältere Verträge; das Modell stellt auf den Tag des Versicherungsfalls oder der Erhöhung ab. Die Regel zur Form in § 34a gilt für Vereinbarungen nach dem 1. Juli 2012 (§ 191c Abs 11).

## Nicht modelliert

* @nicht-modelliert p32/t1/satz1: Vertragliche Pflichten zur Vorbeugung bleiben neben dem Gesetz bestehen; ihre Folgen stehen in `VersVG.Obliegenheit`.
* @nicht-modelliert p34a/t1/satz2: Welche Form der Vertrag für Meldungen verlangen darf: geschriebene Form immer, Schriftform nur nach `VersVG.Form.schriftformKlausel`.
* Was „unverzüglich“ im Einzelfall heißt; die Funktionen nehmen den Tag, an dem die Meldung hätte ankommen müssen.
* Mitversicherte Personen (§ 78).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23 bis 32, 34a VersVG (Gefahrerhöhung: Kündigung, Leistungsfreiheit, Teile des Vertrags, abweichende Klauseln), OGH RS0080030, RS0080428, RS0130047 | `versvg_gefahr_was_zaehlt`, `versvg_gefahr_art`, `versvg_gefahr_kuendigung`, `versvg_gefahr_selbst_erhoeht`, `versvg_gefahr_nicht_gemeldet`, `versvg_gefahr_versicherer_schweigt`, `versvg_gefahr_gesetzesaenderung`, `versvg_gefahr_altes_recht`, `versvg_gefahr_teil`, `versvg_gefahr_klausel`

namespace AustrianLawLean.VersVG.Gefahrerhoehung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Anzeigepflicht (Einfluss Leistung gemeinsam trotzVerletzung)

/-! ## Was zählt -/

/-- Eine Änderung nach dem Antrag. -/
structure Aenderung where
  /-- Unter dem Strich ist ein Schaden wahrscheinlicher oder größer als bei Abschluss. -/
  mehrGefahr : Bool
  /-- Erheblich: Ein Versicherer würde deshalb kündigen oder mehr Prämie verlangen. -/
  erheblich : Bool
  /-- Auf eine gewisse Dauer angelegt oder immer wieder. -/
  aufDauer : Bool
  /-- Allgemein üblich, oder nach den Umständen als mitversichert anzusehen. -/
  mitversichert : Bool
  deriving DecidableEq, Repr

/-- **§ 29 mit OGH RS0080237, RS0080428, RS0130147:** Ist das eine Gefahrerhöhung im Sinn des Gesetzes?

* @key p29/t1/satz1
* @key p29/t1/satz2 -/
def zaehlt (a : Aenderung) : Bool := a.mehrGefahr && a.erheblich && a.aufDauer && !a.mitversichert

/-- **§ 30:** Fällt der Zeitpunkt in den geschützten Zeitraum? Zwischen Antrag und Annahme nur, wenn der Versicherer bei der Annahme nichts davon wusste. Vor dem Antrag geht es um die Anzeigepflicht.

* @key p30/t1/satz1 -/
def imZeitraum (antrag annahme erhoehung : Datum) (beiAnnahmeBekannt : Bool) : Bool :=
  Datum.le antrag erhoehung && (Datum.lt annahme erhoehung || !beiAnnahmeBekannt)

/-- Von wem die Erhöhung kommt. -/
inductive Herkunft where
  /-- Vom Kunden bewusst oder grob verkannt vorgenommen oder gestattet, und er musste erkennen, dass ein Schaden wahrscheinlicher wird. -/
  | selbstVerschuldet
  /-- Vom Kunden vorgenommen oder gestattet, aber ohne Verschulden. -/
  | selbstUnverschuldet
  /-- Unabhängig vom Willen des Kunden. -/
  | fremd
  /-- Durch allgemein bekannte Umstände, die nicht nur einzelne Kunden betreffen, etwa ein neues Gesetz. -/
  | allgemein
  deriving DecidableEq, Repr

/-- Wie der Kunde zu seiner eigenen Handlung stand. -/
structure Haltung where
  /-- Der Versicherer hat zugestimmt. -/
  einwilligung : Bool
  /-- Er kannte die Erhöhung, oder sie sprang ins Auge (OGH RS0080030). -/
  bewusst : Bool
  /-- Bewiesen: Ihn trifft kein Verschulden. -/
  schuldlos : Bool
  /-- Anlass war das Interesse des Versicherers, ein Ereignis, für das er haftet, oder ein Gebot der Menschlichkeit (§ 26). -/
  gerechtfertigt : Bool
  deriving DecidableEq, Repr

/-- **§§ 23, 25, 26:** Wie zählt eine Erhöhung durch den Kunden? `none`: gar nicht.

* @key p23/abs1/satz1
* @key p25/abs2/satz1
* @key p26/t1/satz1 -/
def selbst (h : Haltung) : Option Herkunft :=
  if h.einwilligung || h.gerechtfertigt then none
  else if h.bewusst && !h.schuldlos then some .selbstVerschuldet
  else some .selbstUnverschuldet

/-- **§ 23 Abs 2, § 27 Abs 2, 3:** Muss der Kunde die Erhöhung melden, sobald er davon weiß? Für allgemein bekannte Umstände seit 1995 nicht mehr.

* @key p23/abs2/satz1
* @key p27/abs2/satz1
* @key p27/abs3/satz1 -/
def meldepflicht (h : Herkunft) (erhoehung : Datum) : Bool := h ≠ .allgemein || Datum.lt erhoehung ⟨1995, 1, 1⟩

/-! ## Kündigung -/

/-- **§ 24 Abs 1, § 27 Abs 1:** Letzter Tag des Vertrags, wenn die Kündigung am Tag `zugang` ankommt.

* @key p24/abs1/satz1
* @key p24/abs1/satz2
* @key p27/abs1/satz1 -/
def vertragsende (h : Herkunft) (zugang : Datum) : Datum :=
  match h with
  | .selbstVerschuldet => zugang
  | _ => zugang.plusMonate 1

/-- **§ 24 Abs 2, § 27 Abs 1, 3:** Kann der Versicherer am Tag `tag` noch kündigen? `kenntnis`: Tag, an dem er von der Erhöhung erfuhr.

* @key p24/abs2/satz1
* @key p27/abs1/satz2
* @key p27/abs3/satz1 -/
def nochKuendbar (h : Herkunft) (erhoehung kenntnis tag : Datum) (k : Fristkalender := argKalender) : Wertung :=
  if meldepflicht h erhoehung then inFrist k (kenntnis.plusMonate 1) tag
  else if inFrist k (erhoehung.plusJahre 1) tag = .ja then .ja
  else if inFrist k (kenntnis.plusJahre 1) tag = .nein then .nein
  else .offen

/-- **§ 24 Abs 2, § 27 Abs 1:** Gilt die Kündigung vom Tag `zugang`? Nicht, wenn der alte Zustand vorher wiederhergestellt war; am selben Tag ist es `offen`. -/
def kuendigungGilt (h : Herkunft) (erhoehung kenntnis zugang : Datum) (wiederhergestellt : Option Datum) (k : Fristkalender := argKalender) : Wertung :=
  let rest : Wertung := match wiederhergestellt with
    | none => .ja
    | some w => if Datum.lt w zugang then .nein else if w = zugang then .offen else .ja
  (nochKuendbar h erhoehung kenntnis zugang k).und rest

/-! ## Leistung nach einem Versicherungsfall -/

/-- Was zur Beurteilung eines Versicherungsfalls nötig ist. Der alte Zustand war nicht wiederhergestellt. -/
structure Fall where
  /-- Von wem die Erhöhung kommt. -/
  herkunft : Herkunft
  /-- Tag der Erhöhung. -/
  erhoehung : Datum
  /-- Tag des Versicherungsfalls. -/
  tag : Datum
  /-- Tag, an dem die Meldung hätte ankommen müssen. `none`: rechtzeitig gemeldet, noch nicht fällig oder ohne Verschulden versäumt. -/
  meldungVersaeumt : Option Datum
  /-- Tag, an dem der Versicherer von der Erhöhung erfuhr. `none`: nie. -/
  kenntnis : Option Datum
  /-- Tag, an dem seine Kündigung ankam. -/
  kuendigung : Option Datum
  /-- Was die Erhöhung bewirkt hat. -/
  einfluss : Einfluss
  deriving DecidableEq, Repr

/-- **§ 25 Abs 1, 2, § 28 Abs 1, 2:** Verliert der Kunde an sich den Schutz? Bei verschuldeter Erhöhung sofort, sonst erst nach einem Monat ohne die nötige Meldung, außer der Versicherer wusste es da schon.

* @key p25/abs1/satz1
* @key p25/abs2/satz2
* @key p28/abs1/satz1
* @key p28/abs2/satz1 -/
def schutzVerloren (f : Fall) : Wertung :=
  match f.herkunft with
  | .selbstVerschuldet => if f.tag = f.erhoehung then .offen else .ja
  | _ => match f.meldungVersaeumt with
    | none => .nein
    | some s => Wertung.ofBool (meldepflicht f.herkunft f.erhoehung && Datum.lt (s.plusMonate 1) f.tag && !(f.kenntnis.any fun t => Datum.le t s))

/-- War am Tag des Versicherungsfalls schon rechtzeitig gekündigt? -/
def gekuendigt (f : Fall) (k : Fristkalender) : Wertung :=
  match f.kenntnis, f.kuendigung with
  | some t, some z => if Datum.le z f.tag then nochKuendbar f.herkunft f.erhoehung t z k else .nein
  | _, _ => .nein

/-- Unmögliche Eingabe: gekündigt, ohne von der Erhöhung zu wissen oder bevor der Versicherer davon wusste. -/
def widerspruch (f : Fall) : Bool :=
  match f.kuendigung with
  | none => false
  | some z => !(f.kenntnis.any fun t => Datum.le t z)

/-- **§ 25 Abs 3, § 28 Abs 2:** Hat der Versicherer seine Kündigung versäumt? Er wusste Bescheid, die Frist war beim Versicherungsfall vorbei, und er hatte nicht gekündigt. -/
def kuendigungVersaeumt (f : Fall) (k : Fristkalender) : Wertung :=
  match f.kenntnis with
  | none => .nein
  | some t => (nochKuendbar f.herkunft f.erhoehung t f.tag k).nicht.und (gekuendigt f k).nicht

/-- War der Vertrag beim Versicherungsfall durch die Kündigung schon beendet? Bei sofortiger Kündigung am selben Tag ist es `offen`. -/
def beendet (f : Fall) (k : Fristkalender) : Wertung :=
  match f.kuendigung with
  | none => .nein
  | some z =>
    let lage : Wertung := if Datum.lt (vertragsende f.herkunft z) f.tag then .ja
      else if f.herkunft = .selbstVerschuldet && z = f.tag then .offen else .nein
    lage.und (gekuendigt f k)

/-- **§§ 25, 28:** Was der Versicherer zahlen muss. Versicherungsfall vor dem 6. April 1959 oder widersprüchliche Angaben zur Kündigung: kein Ergebnis.

* @key p25/abs3/satz1
* @key p28/abs2/satz2 -/
def leistung (f : Fall) (k : Fristkalender := argKalender) : Option Leistung :=
  if Datum.lt f.tag ⟨1959, 4, 6⟩ || widerspruch f then none
  else some (
    if Datum.lt f.tag f.erhoehung then .voll
    else
      let trotzdem := trotzVerletzung f.tag f.einfluss
      let laufend := match (schutzVerloren f).und (kuendigungVersaeumt f k).nicht with
        | .ja => trotzdem
        | .nein => .voll
        | .offen => gemeinsam trotzdem .voll
      match beendet f k with
      | .ja => .nichts
      | .nein => laufend
      | .offen => gemeinsam .nichts laufend)

/-! ## Nur ein Teil ist betroffen -/

/-- **§ 31 Abs 1, 3:** Darf der Versicherer den ganzen Vertrag beenden oder die ganze Leistung verweigern, obwohl die Gefahr nur bei einem Teil der Sachen oder Personen gestiegen ist? Nur wenn er den Rest allein nicht zu denselben Bedingungen versichert hätte.

* @key p31/abs1/satz1
* @key p31/abs3/satz1 -/
def auchDenRest (nurEinTeil restSoNichtVersichert : Bool) : Bool := !nurEinTeil || restSoNichtVersichert

/-- **§ 31 Abs 2:** Beendet der Versicherer nur einen Teil, kann der Kunde den Rest kündigen. `termin`: Ende, das er wählt; `periodenende`: Ende der Versicherungsperiode, in der die Teilbeendigung wirkt.

* @key p31/abs2/satz1 -/
def kundeKuendigtRest (teilBeendet : Bool) (termin periodenende : Datum) : Bool := teilBeendet && Datum.le termin periodenende

/-! ## Abweichende Klauseln -/

/-- Wie die Klausel für den Kunden im Vergleich zum Gesetz ausfällt, Vor- und Nachteile zusammen, betrachtet bei Abschluss. -/
inductive Vergleich where
  /-- Besser oder gleich gut. -/
  | mindestensGleich
  /-- Schlechter. -/
  | schlechter
  /-- Zweifelhaft. -/
  | zweifelhaft
  deriving DecidableEq, Repr

/-- **§ 34a mit OGH RS0130047:** Kann sich der Versicherer auf eine Klausel berufen, die von §§ 16 bis 30 oder § 34 Abs 2 abweicht? `frei`: Die Beschränkungen der Vertragsfreiheit gelten nicht: Transport von Gütern, Kredit, Kursverluste, laufende Versicherung (§ 187), Seeversicherung und Rückversicherung (§ 186). Andere Gesetze, etwa § 879 ABGB, prüft die Funktion nicht.

* @key p34a/t1/satz1 -/
def klauselHaelt (v : Vergleich) (frei : Bool) : Bool := frei || v = .mindestensGleich

/-! ## Sätze -/

/-- Beispiel: Seit 1. Juni 2026 läuft in der versicherten Garage ein Betrieb, der Kunde musste die Gefahr erkennen, am 20. Oktober brennt es deswegen. -/
def beispiel : Fall :=
  { herkunft := .selbstVerschuldet, erhoehung := ⟨2026, 6, 1⟩, tag := ⟨2026, 10, 20⟩, meldungVersaeumt := none, kenntnis := none,
    kuendigung := none, einfluss := .eintritt }

/-- **Was zählt:** mehr Gefahr, erheblich, auf Dauer und nicht mitversichert. Zwischen Antrag und Annahme zählt es, wenn der Versicherer nichts wusste. -/
theorem versvg_gefahr_was_zaehlt :
    zaehlt ⟨true, true, true, false⟩ = true ∧ zaehlt ⟨false, true, true, false⟩ = false ∧ zaehlt ⟨true, false, true, false⟩ = false ∧
    zaehlt ⟨true, true, false, false⟩ = false ∧ zaehlt ⟨true, true, true, true⟩ = false ∧
    imZeitraum ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ ⟨2026, 3, 10⟩ false = true ∧ imZeitraum ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ ⟨2026, 3, 10⟩ true = false ∧
    imZeitraum ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ ⟨2026, 3, 1⟩ false = false ∧ imZeitraum ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ ⟨2026, 3, 21⟩ true = true ∧
    imZeitraum ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ ⟨2026, 3, 2⟩ false = true ∧ imZeitraum ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ ⟨2026, 3, 20⟩ true = false := by
  decide

/-- **Eigene Erhöhung:** Mit Zustimmung des Versicherers oder aus Menschlichkeit zählt sie nicht. Verschuldet ist sie nur, wenn der Kunde sie kannte oder sie ins Auge sprang. -/
theorem versvg_gefahr_art :
    selbst ⟨false, true, false, false⟩ = some .selbstVerschuldet ∧ selbst ⟨false, true, true, false⟩ = some .selbstUnverschuldet ∧
    selbst ⟨false, false, false, false⟩ = some .selbstUnverschuldet ∧ selbst ⟨true, true, false, false⟩ = none ∧
    selbst ⟨false, true, false, true⟩ = none := by decide

/-- **Kündigung:** Bei verschuldeter Erhöhung endet der Vertrag sofort, sonst nach einem Monat. Der Versicherer hat dafür einen Monat ab Kenntnis (15. November 2026 ist ein Sonntag); ist die Gefahr wieder weg, geht es nicht mehr. -/
theorem versvg_gefahr_kuendigung :
    vertragsende .selbstVerschuldet ⟨2026, 10, 1⟩ = ⟨2026, 10, 1⟩ ∧ vertragsende .selbstUnverschuldet ⟨2026, 10, 1⟩ = ⟨2026, 11, 1⟩ ∧
    vertragsende .fremd ⟨2026, 10, 1⟩ = ⟨2026, 11, 1⟩ ∧
    kuendigungGilt .fremd ⟨2026, 6, 1⟩ ⟨2026, 10, 15⟩ ⟨2026, 11, 16⟩ none = .ja ∧
    kuendigungGilt .fremd ⟨2026, 6, 1⟩ ⟨2026, 10, 15⟩ ⟨2026, 11, 17⟩ none = .nein ∧
    kuendigungGilt .fremd ⟨2026, 6, 1⟩ ⟨2026, 10, 15⟩ ⟨2026, 11, 10⟩ (some ⟨2026, 11, 9⟩) = .nein ∧
    kuendigungGilt .fremd ⟨2026, 6, 1⟩ ⟨2026, 10, 15⟩ ⟨2026, 11, 10⟩ (some ⟨2026, 11, 10⟩) = .offen ∧
    kuendigungGilt .fremd ⟨2026, 6, 1⟩ ⟨2026, 10, 15⟩ ⟨2026, 11, 10⟩ (some ⟨2026, 11, 11⟩) = .ja := by
  decide +kernel

/-- **Selbst erhöht:** Der Versicherer zahlt nichts, wenn die Gefahr zum Schaden beigetragen hat. Hat sie nur die Höhe beeinflusst, zahlt er den Rest; hatte sie keinen Einfluss oder lag der Schaden vorher, alles. -/
theorem versvg_gefahr_selbst_erhoeht :
    leistung beispiel = some .nichts ∧ leistung { beispiel with einfluss := .nurUmfang } = some .soweit ∧
    leistung { beispiel with einfluss := .keiner } = some .voll ∧ leistung { beispiel with tag := ⟨2026, 5, 31⟩ } = some .voll ∧
    leistung { beispiel with tag := ⟨2026, 6, 1⟩ } = some .offen ∧ leistung { beispiel with herkunft := .selbstUnverschuldet } = some .voll := by
  decide +kernel

/-- **Fremde Gefahr nicht gemeldet:** Einen Monat nach dem Tag, an dem die Meldung hätte da sein müssen, bleibt der Schutz, dann endet er. Wusste der Versicherer es an diesem Tag schon, bleibt er. Wer rechtzeitig meldet, verliert nichts. -/
theorem versvg_gefahr_nicht_gemeldet :
    let f : Fall := { beispiel with herkunft := .fremd, meldungVersaeumt := some ⟨2026, 9, 19⟩ }
    leistung f = some .nichts ∧ leistung { f with tag := ⟨2026, 10, 19⟩ } = some .voll ∧
    leistung { f with meldungVersaeumt := none } = some .voll ∧ leistung { f with einfluss := .keiner } = some .voll ∧
    schutzVerloren { f with kenntnis := some ⟨2026, 9, 19⟩ } = .nein ∧ schutzVerloren { f with kenntnis := some ⟨2026, 9, 20⟩ } = .ja ∧
    leistung { f with herkunft := .selbstUnverschuldet } = some .nichts := by
  decide +kernel

/-- **Weiß der Versicherer Bescheid und kündigt nicht,** zahlt er für Fälle nach Ablauf des Monats alles. Hat er rechtzeitig gekündigt, zahlt er für Fälle nach dem Vertragsende nichts, auch wenn die Gefahr keine Rolle gespielt hat. Eine Kündigung, bevor er davon wusste, passt nicht zusammen: kein Ergebnis. -/
theorem versvg_gefahr_versicherer_schweigt :
    let f : Fall := { beispiel with kenntnis := some ⟨2026, 9, 15⟩ }
    leistung f = some .voll ∧ leistung { f with tag := ⟨2026, 10, 15⟩ } = some .nichts ∧
    leistung { f with herkunft := .fremd, kuendigung := some ⟨2026, 10, 12⟩, tag := ⟨2026, 10, 12⟩ } = some .voll ∧
    leistung { f with kuendigung := some ⟨2026, 10, 15⟩, einfluss := .keiner } = some .nichts ∧
    leistung { f with kuendigung := some ⟨2026, 10, 16⟩ } = some .voll ∧
    leistung { f with kuendigung := some ⟨2026, 10, 12⟩, tag := ⟨2026, 10, 12⟩, einfluss := .keiner } = some .offen ∧
    leistung { f with kuendigung := some ⟨2026, 10, 12⟩, tag := ⟨2026, 10, 12⟩ } = some .nichts ∧
    leistung { f with herkunft := .fremd, kuendigung := some ⟨2026, 10, 12⟩ } = some .voll ∧
    leistung { f with herkunft := .fremd, kuendigung := some ⟨2026, 10, 12⟩, tag := ⟨2026, 11, 13⟩, einfluss := .keiner } = some .nichts ∧
    leistung { f with herkunft := .fremd, kuendigung := some ⟨2026, 10, 12⟩, tag := ⟨2026, 11, 12⟩, einfluss := .keiner } = some .voll ∧
    leistung { f with kuendigung := some ⟨2026, 11, 30⟩ } = some .voll ∧
    leistung { f with kenntnis := none, kuendigung := some ⟨2026, 10, 12⟩, einfluss := .keiner } = none ∧
    leistung { f with kuendigung := some ⟨2026, 9, 14⟩, einfluss := .keiner } = none ∧
    leistung { f with kuendigung := some ⟨2026, 9, 15⟩, einfluss := .keiner } = some .nichts := by
  decide +kernel

/-- **Neue Gesetze muss man nicht melden,** und der Versicherer hat ein Jahr Zeit. Ob das Jahr mit dem Gesetz oder mit seiner Kenntnis beginnt, ist offen. -/
theorem versvg_gefahr_gesetzesaenderung :
    meldepflicht .allgemein ⟨2025, 1, 1⟩ = false ∧ meldepflicht .fremd ⟨2025, 1, 1⟩ = true ∧ meldepflicht .allgemein ⟨1994, 12, 31⟩ = true ∧
    meldepflicht .allgemein ⟨1995, 1, 1⟩ = false ∧
    nochKuendbar .allgemein ⟨2025, 6, 2⟩ ⟨2025, 9, 3⟩ ⟨2026, 6, 2⟩ = .ja ∧ nochKuendbar .allgemein ⟨2025, 6, 2⟩ ⟨2025, 9, 3⟩ ⟨2026, 6, 3⟩ = .offen ∧
    nochKuendbar .allgemein ⟨2025, 6, 2⟩ ⟨2025, 9, 3⟩ ⟨2026, 9, 3⟩ = .offen ∧ nochKuendbar .allgemein ⟨2025, 6, 2⟩ ⟨2025, 9, 3⟩ ⟨2026, 9, 4⟩ = .nein ∧
    nochKuendbar .fremd ⟨2025, 6, 2⟩ ⟨2025, 9, 3⟩ ⟨2025, 10, 6⟩ = .nein ∧
    leistung { beispiel with herkunft := .allgemein, meldungVersaeumt := some ⟨2026, 7, 1⟩ } = some .voll := by
  decide +kernel

/-- **Vor 1995** gab es bei Einfluss auf die Höhe gar nichts, seither den Rest. Vor dem 6. April 1959 gibt es kein Ergebnis. -/
theorem versvg_gefahr_altes_recht :
    let f : Fall := { beispiel with erhoehung := ⟨1959, 4, 1⟩, einfluss := .nurUmfang }
    leistung { f with tag := ⟨1994, 12, 31⟩ } = some .nichts ∧ leistung { f with tag := ⟨1995, 1, 1⟩ } = some .soweit ∧
    leistung { f with tag := ⟨1959, 4, 6⟩ } = some .nichts ∧ leistung { f with tag := ⟨1959, 4, 5⟩ } = none := by
  decide +kernel

/-- **Nur ein Teil betroffen:** Der Rest bleibt versichert, außer der Versicherer hätte ihn allein so nicht genommen. Der Kunde kann den Rest dann selbst kündigen, spätestens zum Ende der laufenden Periode. -/
theorem versvg_gefahr_teil :
    auchDenRest true false = false ∧ auchDenRest true true = true ∧ auchDenRest false false = true ∧
    kundeKuendigtRest true ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = true ∧ kundeKuendigtRest true ⟨2027, 1, 1⟩ ⟨2026, 12, 31⟩ = false ∧
    kundeKuendigtRest false ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = false := by decide

/-- **Klauseln zum Nachteil des Kunden halten nicht,** auch nicht im Zweifel, außer in den freien Sparten, etwa beim Transport von Gütern. -/
theorem versvg_gefahr_klausel :
    klauselHaelt .mindestensGleich false = true ∧ klauselHaelt .schlechter false = false ∧ klauselHaelt .zweifelhaft false = false ∧
    klauselHaelt .schlechter true = true := by decide

end AustrianLawLean.VersVG.Gefahrerhoehung
