import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Was die Polizei bei einem Betretungs- und Annäherungsverbot tun muss (§ 38a Abs 2 bis 7 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 38a (`NOR40235793`) in Kraft ab 1. September 2021.

Wann das Verbot erlaubt ist, wie lange es gilt und was der Gefährder tun muss, steht in `SPG.Betretungsverbot`. Hier geht es um die Pflichten von Polizei und Behörde.

* **Gegenüber dem Gefährder:** Bereich nennen, Schlüssel abnehmen, das Nötigste packen lassen, über Beratung und Ausnahmen informieren, nach einer Zustelladresse fragen.
* **Gegenüber dem Gefährdeten:** über die einstweilige Verfügung und Opferschutzeinrichtungen informieren.
* **Kinder:** Wohnt ein Kind in der Wohnung, muss die Polizei sofort die Kinder- und Jugendhilfe informieren.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach § 38a SPG.

* **VwGH Ra 2026/01/0042** (`ECLI:AT:VWGH:2026:RA2026010042.L01`): Ein »bloß vor Dritten bzw. in Abwesenheit des Gefährders erklärtes "Betretungs- und Annäherungsverbot"« hat keine Wirkung.
* **VwGH Ro 2024/01/0008** (`ECLI:AT:VWGH:2025:RO2024010008.J01`): Die Anordnung »ist auch durch telefonische Erklärung eines Organs des öffentlichen Sicherheitsdienstes gegenüber dem Gefährder möglich«.
* **VwGH Ro 2024/01/0008** (`ECLI:AT:VWGH:2025:RO2024010008.J04`): Bei mehreren Gefährdeten »ist im Hinblick auf den Schutz jeder Person ein gesondertes Betretungs- und Annäherungsverbot über den Gefährder zu verhängen«.
* **VwGH Ra 2024/01/0270** (`ECLI:AT:VWGH:2026:RA2024010270.L02`): »Zusätzliche Ermittlungen durch die einschreitenden Beamten sind angesichts des Präventionscharakters eines Betretungsverbotes nicht zu verlangen.« Es zählt, was sie zu diesem Zeitpunkt wissen.
* **VwGH Ro 2023/01/0010** (`ECLI:AT:VWGH:2026:RO2023010010.J03`): Dass die Aufhebung des Verbots die Beschwerde des Gefährders gegen die Anordnung ausschließe, »ist verfehlt«.
* **VwGH Ro 2023/01/0010** (`ECLI:AT:VWGH:2026:RO2023010010.J04`): Überprüft die Behörde das Verbot nicht, ist das »im Wege des § 88 Abs. 2 SPG bekämpfbar«.
* **VfGH G105/2023 ua** (Dokumentnummer `JFR_20231207_23G00105_01`): Die Pflicht zur Gewaltpräventionsberatung verstößt nicht gegen die Verfassung.

## Befunde

* **Nur gegenüber dem Gefährder selbst** (`spg_verbot_wirksam`): Es genügt nicht, das Verbot der Familie zu sagen. Ein Telefonat mit ihm genügt.
* **Jede gefährdete Person bekommt ihr eigenes Verbot** (`spg_verbot_wirksam`).
* **Die Jugendhilfe wird immer informiert** (`spg_verbot_wen_informieren`), wenn ein Kind in der Wohnung wohnt, auch wenn nicht das Kind gefährdet ist. Schule oder andere Betreuer nur, wenn das Kind gefährdet ist und es im Einzelfall erforderlich scheint.
* **Keine Zustelladresse** (`spg_verbot_zustellung`): Wer keine nennt, dem kann durch Hinterlegung zugestellt werden, ohne dass jemand die Zustellung versucht.
* **Aufgehoben heißt nicht erledigt** (VwGH Ro 2023/01/0010): Der Gefährder kann die Anordnung trotzdem bekämpfen.

## Auslegung

* **Verbot nur gegenüber der Familie ausgesprochen:** Es ist gegenüber dem Gefährder nicht wirksam. Ob er sich trotzdem dagegen beschweren kann, etwa weil die Polizei es behandelt, als gälte es, bleibt `offen`.
* **Fehlt ein Schritt:** Ob das Verbot deshalb unwirksam ist, sagt § 38a nicht. Das Modell nennt nur, was fehlt.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. § 38a gilt so seit 1. September 2021.

## Nicht modelliert

* Siehe `SPG.Betretungsverbot`: Voraussetzungen, Dauer, Ausnahmen, Beratung, Schlüssel und Fristen.
* @nicht-modelliert p38a/abs6: Was die Polizei für das Gericht und die Kinder- und Jugendhilfe dokumentieren muss.
* Das vorläufige Waffenverbot (siehe `WaffG.Vorlaeufig`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 38a Abs 2 bis 7 SPG, VwGH Ra 2026/01/0042, Ro 2024/01/0008, Ro 2023/01/0010 | `spg_verbot_wirksam`, `spg_verbot_schritte`, `spg_verbot_wen_informieren`, `spg_verbot_zustellung`, `spg_verbot_aufheben`, `spg_verbot_eigene_wohnung`

namespace AustrianLawLean.SPG.BetretungsverbotAblauf

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Wie das Verbot ausgesprochen wird. -/
inductive Ausspruch where
  | persoenlich
  | telefonischZumGefaehrder
  /-- Nur gegenüber anderen, etwa der Familie, oder in seiner Abwesenheit. -/
  | nurVorDritten
  deriving DecidableEq, Repr

/-- VwGH Ra 2026/01/0042, Ro 2024/01/0008: Ist das Verbot damit wirksam angeordnet? -/
def Ausspruch.wirksam : Ausspruch → Bool
  | .persoenlich | .telefonischZumGefaehrder => true
  | .nurVorDritten => false

/-- VwGH Ro 2024/01/0008: Wie viele Verbote braucht es, um alle Gefährdeten zu schützen? Für jede Person eines, Mehrfachnennungen zählen nur einmal. -/
def noetigeVerbote (gefaehrdete : List String) : Nat := gefaehrdete.eraseDups.length

/-- Was die Polizei dem Gefährder gegenüber tun muss. -/
inductive Schritt where
  /-- Den Verbotsbereich zur Kenntnis bringen. -/
  | bereichNennen
  /-- Alle Schlüssel zur Wohnung abnehmen. -/
  | schluesselAbnehmen
  /-- Gelegenheit geben, dringend benötigte persönliche Sachen mitzunehmen und sich über Unterkünfte zu informieren. -/
  | packenLassen
  /-- Über die Pflicht zur Beratung, die Folgen eines Verstoßes und den Antrag auf Ausnahmen informieren. -/
  | informieren
  /-- Eine Adresse für Zustellungen verlangen und auf die Folgen hinweisen, wenn er keine nennt. -/
  | adresseVerlangen
  /-- Ihn wegweisen, wenn er sich im Verbotsbereich aufhält. -/
  | wegweisen
  deriving DecidableEq, Repr

/-- Lage bei der Anordnung. -/
structure Lage where
  hatSchluessel : Bool
  istImVerbotsbereich : Bool
  deriving DecidableEq, Repr

/-- § 38a Abs 2: Welche Schritte sind nötig?
    * @key p38a/abs2/satz1
    * @key p38a/abs2/z1
    * @key p38a/abs2/z3
    * @key p38a/abs2/z4
    * @key p38a/abs2/z6 -/
def Lage.schritte (l : Lage) : List Schritt :=
  [.bereichNennen] ++ (if l.hatSchluessel then [.schluesselAbnehmen] else []) ++ [.packenLassen, .informieren, .adresseVerlangen] ++
    (if l.istImVerbotsbereich then [.wegweisen] else [])

/-- § 38a Abs 2: Was hat die Polizei versäumt? -/
def Lage.versaeumt (l : Lage) (getan : List Schritt) : List Schritt := l.schritte.filter fun s => !getan.contains s

/-- § 38a Abs 2 Z 2: Darf sie den Gefährder nach den Schlüsseln durchsuchen? `erforderlich`: etwa weil er sie nicht herausgibt.
    * @key p38a/abs2/z2 -/
def darfNachSchluesselnDurchsuchen (hatSchluessel erforderlich : Wertung) : Wertung := und hatSchluessel erforderlich

/-- § 38a Abs 2 Z 5: Darf durch Hinterlegung zugestellt werden, ohne die Zustellung zu versuchen? Das endet, sobald er eine Adresse nennt.
    * @key p38a/abs2/z5 -/
def hinterlegungOhneVersuch (adresseVerlangt adresseGenannt : Bool) : Bool := adresseVerlangt && !adresseGenannt

/-- Wen die Polizei zu informieren hat. -/
inductive Empfaenger where
  /-- Der Gefährdete: über die einstweilige Verfügung und Opferschutzeinrichtungen. -/
  | gefaehrdeter
  /-- Wer ein gefährdetes Kind regelmäßig in seiner Obhut hat, etwa die Schule. -/
  | obhut
  /-- Der örtlich zuständige Kinder- und Jugendhilfeträger. -/
  | jugendhilfe
  deriving DecidableEq, Repr

structure Kinder where
  /-- Der Gefährdete ist minderjährig. -/
  gefaehrdeterMinderjaehrig : Bool
  /-- Die Information der Obhutspersonen erscheint im Einzelfall erforderlich. -/
  informationErforderlich : Wertung
  /-- In der Wohnung wohnt ein Minderjähriger. -/
  wohntDort : Bool
  deriving DecidableEq, Repr

/-- § 38a Abs 4: Muss die Polizei diese Stelle sofort informieren?
    * @key p38a/abs4/satz1
    * @key p38a/abs4/satz2
    * @key p38a/abs4/z1
    * @key p38a/abs4/z2
    * @key p38a/abs4/s1 -/
def Kinder.mussInformieren (k : Kinder) : Empfaenger → Wertung
  | .gefaehrdeter => ja
  | .obhut => und (ofBool k.gefaehrdeterMinderjaehrig) k.informationErforderlich
  | .jugendhilfe => ofBool k.wohntDort

/-- § 38a Abs 1 Satz 1, Abs 3 Satz 1: Ist das Verbot auch für die eigene Wohnung des Gefährders zulässig? `gefaehrdeterWohntDort`: In der Wohnung wohnt ein Gefährdeter. `anzunehmen`: Ein gefährlicher Angriff auf Leben, Gesundheit oder Freiheit ist anzunehmen; er muss nicht in der Wohnung drohen. `wahrtPrivatleben`: Der Eingriff in sein Privatleben ist verhältnismäßig.
    * @key p38a/abs3/satz1 -/
def eigeneWohnung (gefaehrdeterWohntDort : Bool) (anzunehmen wahrtPrivatleben : Wertung) : Wertung := und (ofBool gefaehrdeterWohntDort) (und anzunehmen wahrtPrivatleben)

/-- § 38a Abs 7 Satz 2 und 3: Muss die Behörde das Verbot aufheben? Vorher muss sie den Gefährdeten informieren, beides möglichst mündlich oder durch persönliche Übergabe.
    * @key p38a/abs7/satz2
    * @key p38a/abs7/satz3 -/
def mussAufheben (haetteAngeordnetWerdenDuerfen : Wertung) : Wertung := nicht haetteAngeordnetWerdenDuerfen

/-- VwGH Ro 2023/01/0010: Kann der Gefährder die Anordnung beim Landesverwaltungsgericht bekämpfen? Nach dieser Entscheidung auch dann, wenn die Behörde das Verbot schon aufgehoben hat. Wurde es ihm gegenüber nie ausgesprochen, ist die Antwort `offen`. -/
def beschwerdeMoeglich (a : Ausspruch) : Wertung := if a.wirksam then ja else offen

/-- Befund: Wirksam wird das Verbot nur gegenüber dem Gefährder, persönlich oder am Telefon. Zwei Gefährdete brauchen zwei Verbote. -/
theorem spg_verbot_wirksam :
    Ausspruch.persoenlich.wirksam = true ∧ Ausspruch.telefonischZumGefaehrder.wirksam = true ∧ Ausspruch.nurVorDritten.wirksam = false ∧
    noetigeVerbote ["Lisa", "Mia"] = 2 ∧ noetigeVerbote ["Lisa", "Lisa"] = 1 ∧ noetigeVerbote [] = 0 := by
  decide

/-- Schlüssel und Wegweisung sind nur nötig, wo es Schlüssel gibt und der Gefährder noch dort ist. Die übrigen Schritte braucht es immer. -/
theorem spg_verbot_schritte :
    Lage.schritte ⟨true, true⟩ = [.bereichNennen, .schluesselAbnehmen, .packenLassen, .informieren, .adresseVerlangen, .wegweisen] ∧
    Lage.schritte ⟨false, false⟩ = [.bereichNennen, .packenLassen, .informieren, .adresseVerlangen] ∧
    Lage.versaeumt ⟨true, false⟩ [.bereichNennen, .packenLassen, .informieren, .adresseVerlangen] = [.schluesselAbnehmen] ∧
    darfNachSchluesselnDurchsuchen ja ja = ja ∧ darfNachSchluesselnDurchsuchen ja nein = nein ∧ darfNachSchluesselnDurchsuchen nein ja = nein := by
  decide

/-- Befund: Wohnt ein Kind in der Wohnung, muss die Jugendhilfe es sofort erfahren. Betreuer erfahren es nur, wenn das Kind gefährdet ist und es erforderlich scheint. -/
theorem spg_verbot_wen_informieren :
    let k : Kinder := ⟨true, ja, true⟩
    k.mussInformieren .gefaehrdeter = ja ∧ k.mussInformieren .jugendhilfe = ja ∧ k.mussInformieren .obhut = ja ∧ { k with gefaehrdeterMinderjaehrig := false }.mussInformieren .jugendhilfe = ja ∧
    { k with gefaehrdeterMinderjaehrig := false }.mussInformieren .obhut = nein ∧ { k with informationErforderlich := nein }.mussInformieren .obhut = nein ∧
    { k with wohntDort := false }.mussInformieren .jugendhilfe = nein := by
  decide

/-- Befund: Ohne Adresse darf ohne Zustellversuch hinterlegt werden, aber nur, wenn die Polizei danach gefragt hat. -/
theorem spg_verbot_zustellung :
    hinterlegungOhneVersuch true false = true ∧ hinterlegungOhneVersuch true true = false ∧ hinterlegungOhneVersuch false false = false := by
  decide

/-- Befund: Hätte das Verbot nicht angeordnet werden dürfen, muss die Behörde es aufheben. Bekämpfen kann es, wem gegenüber es ausgesprochen wurde. -/
theorem spg_verbot_aufheben :
    mussAufheben nein = ja ∧ mussAufheben ja = nein ∧ mussAufheben offen = offen ∧ beschwerdeMoeglich .persoenlich = ja ∧ beschwerdeMoeglich .telefonischZumGefaehrder = ja ∧ beschwerdeMoeglich .nurVorDritten = offen := by
  decide

/-- Auch aus der eigenen Wohnung darf der Gefährder gewiesen werden, wenn dort ein Gefährdeter wohnt und es verhältnismäßig ist. -/
theorem spg_verbot_eigene_wohnung :
    eigeneWohnung true ja ja = ja ∧ eigeneWohnung true nein ja = nein ∧ eigeneWohnung true ja nein = nein ∧ eigeneWohnung true ja offen = offen ∧ eigeneWohnung false ja ja = nein := by
  decide

end AustrianLawLean.SPG.BetretungsverbotAblauf
