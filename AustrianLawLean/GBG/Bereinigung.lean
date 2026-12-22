import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GBG.Grundbuchsfristen

/-!
# Unzulässige und gegenstandslose Eintragungen (GBG §§ 130 bis 132)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 130 (`NOR12025645`), § 131 (`NOR40138283`), § 132 (`NOR12025647`).

Zitate:
* **§ 130 GBG:**
  * § 130 Satz 1: „Ergibt sich aus einer Eintragung, daß ihr Inhalt nach dem Gesetz nicht Gegenstand einer grundbücherlichen Eintragung sein kann, so ist sie von Amts wegen als unzulässig zu löschen.“
  * § 130 Satz 2: „Die Vorschriften des ersten bis dritten und fünften Hauptstückes, insbesondere über die Verständigung der Beteiligten und den Rekurs, sind entsprechend anzuwenden.“
* **§ 131 GBG:**
  * § 131 Abs 1: „Ist eine Eintragung gegenstandslos, so kann sie das Grundbuchsgericht gemäß den §§ 132 bis 135 von Amts wegen löschen.“
  * § 131 Abs 2 Satz 1: „Eine Eintragung ist gegenstandslos, soweit das ihren Gegenstand bildende Recht oder das Recht, auf das sie sich bezieht,“
  * § 131 Abs 2 lit a: „nicht besteht oder aus tatsächlichen Gründen dauernd nicht ausgeübt werden kann,“
  * § 131 Abs 2 lit b: „verjährt ist,“
  * § 131 Abs 2 lit c: „ein Pfandrecht ist, dessen Wert 1 000 Euro nicht übersteigt, sofern die Eintragung des Rechtes mehr als 40 Jahre vor dem Zeitpunkt der Prüfung der Gegenstandslosigkeit erfolgt ist.“
  * § 131 Abs 3: „Im Falle des Abs. 2 lit. c bedarf es zur Löschung eines Pfandrechtes nicht der Zustimmung des Eigentümers, dem das Verfügungsrecht nach § 469 ABGB. zusteht.“
  * § 131 Abs 4: „Abs. 2 lit. c gilt auch für Pfandrechte, bei denen gemäß Artikel 3 der Grundbuchsnovelle, BGBl. Nr. 4/1930, ein Antrag auf Aufrechterhaltung angemerkt ist.“
* **§ 132 GBG:**
  * § 132 Abs 1: „Das Grundbuchsgericht soll das Verfahren zur Löschung gegenstandsloser Eintragungen einleiten, wenn besondere äußere Umstände (zum Beispiel Umschreibung der Grundbuchseinlage wegen Unübersichtlichkeit, Teilveräußerung oder Neubelastung des Grundstückes, Anregung seitens eines Beteiligten) hinreichenden Anlaß dazu geben und Grund zu der Annahme besteht, daß die Eintragung gegenstandslos ist.“
  * § 132 Abs 2: „Das Grundbuchsgericht entscheidet nach freiem Ermessen, ob das Löschungsverfahren einzuleiten und durchzuführen ist; diese Entscheidung ist unanfechtbar.“

Frühere Fassungen des § 131 Abs 2 lit c (am RIS gelesen): von 1. April 1976 bis 31. Juli 1989 (`NOR12025646`) ein für den Berechtigten lediglich wirtschaftlicher Wert
bis 1 000 S, bei wiederkehrenden Leistungen 300 S jährlich, bei Eintragung vor dem 1. Mai 1945; ab 1. August 1989 (`NOR12035049`, mit Euro-Gegenwert `NOR40021737`) 1 500 S und 500 S. Die
geltende Fassung erfasst seit 1. Mai 2012 nur noch Pfandrechte bis 1 000 Euro, die mehr als 40 Jahre eingetragen sind.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): § 130 31 Treffer (zehn gelesen), § 131 zwölf (zehn gelesen), § 132 fünf. VwGH (Rechtssätze): § 130 ein Treffer,
§§ 131, 132 keine; VfGH keine.

* § 130, OGH **RS0126488** (`ECLI:AT:OGH0002:2010:RS0126488`): Grundbuchwidrigkeit unmittelbar aus der Eintragung (in `loeschungUnzulaessig130`). »Eine Eintragung ist nur dann gemäß § 130 GBG amtswegig zu löschen, wenn sich deren Grundbuchwidrigkeit unmittelbar aus der Eintragung selbst und ohne Rückgriff auf die Eintragungsgrundlagen ergibt. Wurde allerdings im Sinne des § 5 Satz 2 GBG ein Vertragspunkt zum Inhalt der Eintragung gemacht, ist auch dieser in die Prüfung nach § 130 GBG miteinzubeziehen.«
* § 130, OGH **RS0060300** (`ECLI:AT:OGH0002:1972:RS0060300`): Welche Eintragungen ihrem Gegenstand nach nichtig sind (Eingabe `kannNichtGegenstandSein`). »Grundbuchswidrige Eintragungen sind mit unheilbarer Nichtigkeit behaftet; sie ziehen daher auf keinen Fall - auch nicht gutgläubigen Dritten gegenüber - Rechtswirkungen nach sich. Darunter fallen jedoch nur solche Eintragungen, die ihres Gegenstandes wegen nicht hätten stattfinden dürfen. Es muss sich um Eintragungen handeln, die ein Recht zum Gegenstand haben, das der geltenden Rechtsordnung überhaupt fremd ist oder dessen Eintragung weder im Grundbuchsgesetz noch in anderen Gesetzen zugelassen ist«
* § 130, OGH **RS0130332** (`ECLI:AT:OGH0002:2015:RS0130332`): Beispiel (Verpflichtung zur Hinterlassung), nur zitiert. »Die in einem „Übergabsvertrag auf den Todesfall“ übernommene vertragliche Verpflichtung des Eigentümers einer Liegenschaft, diese seiner Vertragspartnerin zu hinterlassen, kann mangels gesetzlicher Grundlage nicht im Grundbuch eingetragen werden. Die Eintragung einer derartigen Verpflichtung ist nach § 130 GBG abstrakt unzulässig und unheilbar nichtig. Sie zieht keinerlei Rechtswirkungen nach sich, weder für Dritte noch für die angeblich Berechtigte selbst.«
* § 130, OGH **RS0020445** (`ECLI:AT:OGH0002:1950:RS0020445`): Beispiele zum Bestandrecht, nur zitiert. »1) Ein Bestandvertrag auf unbestimmte Zeit kann nicht Gegenstand einer grundbücherlichen Eintragung sein. 2) Die Einverleibung eines Bestandrechtes auf einem ideellen Liegenschaftsanteil ist unzulässig. 3) Derartige Eintragungen sind nach GBG Nov 1942 zu löschen.«
* § 130, OGH **RS0020435** (`ECLI:AT:OGH0002:1975:RS0020435`): Unrichtigkeit ist nicht Unzulässigkeit, nur zitiert. »Wird ein Bestandrecht gemäß § 9 GBG verbüchert, beruht das Recht aber in Wahrheit auf einem Innominatkontrakt, ist das Grundbuch unrichtig, es liegt aber keine unzulässige Eintragung gemäß § 130 GBG vor.«
* § 130, OGH **RS0011510** (`ECLI:AT:OGH0002:1971:RS0011510`): Gegenstand einer Dienstbarkeit, nur zitiert. »Eine (Grund-)Dienstbarkeit besteht nur dann, wenn sich die Duldung oder Unterlassung, zu der der Eigentümer der belasteten Liegenschaft verpflichtet ist, auf die Nutzung des Grundstückes selbst bezieht. Die Verpflichtung des Eigentümers, auf der belasteten Liegenschaft ein bestimmtes Gewerbe nicht auszuüben, kann nicht Inhalt einer Grunddienstbarkeit sein.«
* § 130, OGH **RS0060931** (`ECLI:AT:OGH0002:1979:RS0060931`): Kein Antragsrecht, nur Anregung (in `antragsrecht130`). »Die Maßnahmen nach § 130 und § 131 GBG dienen der Grundbuchsbereinigung von Amts wegen, sodass den Parteien kein Antragsrecht und kein Rechtsmittel, sondern nur die Möglichkeit einer Anregung zusteht.«
* § 130, OGH **RS0060913** (`ECLI:AT:OGH0002:1954:RS0060913`): Nachweis mit der Urkunde (zur GBGNov 1942), nur zitiert. »(Zur GBGNov 1942). Die offenbare Unrichtigkeit einer bücherlichen Eintragung kann auch mit Hilfe der Urkunde nachgewiesen werden, auf Grund deren die Eintragung vorgenommen wurde.«
* § 130, OGH **RS0102184** (`ECLI:AT:OGH0002:1996:RS0102184`): Keine Löschung einer Vormerkung nach Abweisung der Rechtfertigung (Eingabe `vormerkungNachAbgewiesenerRechtfertigung`). »§§ 130 ff GBG bieten keine taugliche Grundlage dafür, eine eingetragene Vormerkung (samt Folgeeintragungen) nach Abweisung des Rechtfertigungsgesuches von Amts wegen zu löschen (hier: nicht entschieden wurde darüber, ob die gegenständliche Vormerkung auf Antrag in unmittelbarer oder analoger Anwendung des § 46 Abs 2 GBG bücherlich zu beseitigen wäre, wie dies die Rechtsmittelwerber für richtig halten, oder nur mehr über Löschungsklage, wie Hoyer meint).«
* § 132, OGH **RS0060962** (`ECLI:AT:OGH0002:1956:RS0060962`): Die Entscheidung über Einleitung und Durchführung ist unanfechtbar (in `anfechtbar132`). »Die Entscheidung des Grundbuchsgerichtes, ob das Verfahren zur Löschung gegenstandsloser Eintragungen einzuleiten und durchzuführen ist, ergeht nach freiem Ermessen und ist unanfechtbar. Dasselbe gilt, wenn die Ablehnung der angeregten Löschung erst in zweiter Instanz erfolgt (vgl auch SZ 24/193). (Ebenso früher: 3 Ob 46/52, 3 Ob 534/53, 2 Ob 78/54, 3 Ob 823/54).«
* § 131, OGH **RS0126088** (`ECLI:AT:OGH0002:2010:RS0126088`): Anmerkung nach § 40 Abs 2 WEG, nur zitiert. »Wenn ein Erwerb des Mindestanteils durch den aus einer Anmerkung gemäß § 40 Abs 2 WEG 2002 Begünstigten endgültig nicht zustandekommt, wird die Anmerkung gegenstandslos, sodass sie nach den Bestimmungen der §§ 131 ff GBG bei entsprechendem Nachweis gelöscht werden kann.«
* § 131, OGH **RS0121912** (`ECLI:AT:OGH0002:2007:RS0121912`): Unrichtige Anmerkung, nur zitiert.
* § 131, OGH **RS0062313** (`ECLI:AT:OGH0002:1995:RS0062313`): Verbotsanmerkung, nur zitiert. »Eine einstweilige Verfügung bleibt zwar aufrecht, solange sie nicht vom erlassenden Gericht aufgehoben wird (oder aus anderen Gründen außer Kraft tritt); richtet sich jedoch das einstweilige Veräußerungsverbot und Belastungsverbot zufolge einer unbedingt rechtswirksamen Übereignung der verbotsbetroffenen Liegenschaft nicht mehr gegen den Liegenschaftseigentümer (sondern ausschließlich gegen dessen Vormann), steht der den Grundbuchstand berichtigenden Löschung der Verbotsanmerkung gemäß § 57 Abs 1 GBG nichts im Wege. Die in 5 Ob 16/94 zum Ausdruck gebrachte Rechtsmeinung, eine derartige Anmerkung habe bis zur Aufhebung der einstweiligen Verfügung durch das sie erlassende Gericht im Grundbuch zu bleiben, kann nicht aufrechterhalten werden.«
* § 131, OGH **RS0128985** (`ECLI:AT:OGH0002:2013:RS0128985`): Kein § 27 DSG, nur zitiert. »Der das Richtigstellungs- und Löschungsrecht regelnde § 27 DSG ist auf das Grundbuch nicht anzuwenden. Diese Rechte sind in Grundbuchsangelegenheiten nur im Rahmen der Vorschriften des GBG, insbesondere nach §§ 104, 131 ff GBG durchzusetzen.«
* § 131, OGH **RS0060939** (`ECLI:AT:OGH0002:1981:RS0060939`): Die Ablehnung steht dem Antrag nach § 136 nicht entgegen (siehe `GBG.Berichtigung`). »Eine seinerzeitige Ablehnung der amtswegigen Löschung des Grundbuchseintrags gemäß § 131 GBG steht einem Grundbuchsberichtigungsantrag nach § 136 GBG nicht entgegen.«

Nicht übernommen: RS0060928 (schon RS0060962), RS0060923, RS0006799, RS0117697, RS0004962, RS0060979, RS0060986.

VwGH zu § 130: 91/15/0143 (`ECLI:AT:VWGH:1992:1991150143.X03`), nur zitiert.

## Spannungen

**Wortlautfragen** (nicht als Spannung geführt):
* § 132 Abs 1 spricht vom Sollen; fehlt ein besonderer Anlass oder ein Grund zur Annahme, sagt die Bestimmung nicht, dass das Gericht nicht einleiten darf (`offen`).

## Befunde

* **Teilweise Gegenstandslosigkeit (`gegenstandsloserBetrag131_beispiele`):** Gegenstandslos ist die Eintragung nur, „soweit“ es das Recht ist.
* **Kleinbetragsgrenze mit zwei Stichtagen (`pfandrechtKlein131_beispiele`):** Seit 1. Mai 2012 reine Betrags- und Altersgrenze für Pfandrechte; davor jedes Recht mit
  lediglich wirtschaftlichem und geringem Wert, aber nur bei Eintragung vor dem 1. Mai 1945.

## Annahmen

* Beträge in alter Währung werden mit 13,7603 Schilling je Euro verglichen. Die Fassung richtet sich nach dem Tag der Prüfung.
* Unter ‚wirtschaftlicher Wert‘ wird bei Pfandrechten der angegebene Betrag verstanden; die Schätzung selbst ist Eingabe. Ob das Recht für den Berechtigten
  ‚lediglich‘ einen wirtschaftlichen Wert darstellt (frühere Fassungen), ist eine Wertung.

## Mutationstest

Nach den Review-Befunden mit `tools/mutiere.py -j 1`, nur die geänderten Definitionen: 45 Mutanten, 44 gültig, 44 getötet, 0 überlebt, 1 ungültig.

## Nicht modelliert

Der Nachweis der Gründe (§ 133 ist in `GBG.Loeschungsverfahren`), die Ausübung des Ermessens und die Verständigung nach § 130 Satz 2 (Verweisung auf das dritte und
fünfte Hauptstück). Vor dem 1. April 1976 sind die Grenzen nicht gerechnet (`offen`).


Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 130 bis 132 GBG, OGH RS0126488, RS0060931, RS0102184 | `unzulaessig130_beispiele`, `pfandrechtKlein131_beispiele`, `gegenstandslos131_beispiele`

namespace AustrianLawLean.GBG.Bereinigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GBG.Grundbuchsfristen (neuesRecht)

/-! ## § 130 -/

/-- § 130 Satz 1: Ist von Amts wegen als unzulässig zu löschen? Nur wenn sich aus der Eintragung selbst ergibt (RS0126488), dass ihr Inhalt nicht Gegenstand sein kann.
    @key 10001941/p130/t1/satz1
    @nicht-modelliert 10001941/p130/t1/satz2: Verweisung auf die Hauptstücke über Verständigung und Rekurs; siehe `GBG.Beschlusszustellung` und `GBG.Rekursverfahren`. -/
def loeschungUnzulaessig130 (ergibtSichAusDerEintragung : Bool) (kannNichtGegenstandSein : Wertung) : Wertung :=
  if !ergibtSichAusDerEintragung then .nein else kannNichtGegenstandSein

/-- RS0060931: Haben Beteiligte ein Antragsrecht auf die Bereinigung? Nein, nur die Möglichkeit einer Anregung.
    @key 10001941/p130/t1/satz1 -/
def antragsrecht130 : Wertung := .nein

/-! ## § 131 -/

/-- § 131 Abs 2 lit a und b: Ist das Recht gegenstandslos? Es besteht nicht, kann aus tatsächlichen Gründen dauernd nicht ausgeübt werden oder ist verjährt, oder
    es liegt der Fall der lit c vor (`kleinesPfandrecht`, siehe `pfandrechtKlein131`).
    @key 10001941/p131/abs2/satz1
    @key 10001941/p131/abs2/lita
    @key 10001941/p131/abs2/litb -/
def gegenstandslos131 (bestehtNicht dauerndNichtAusuebbar verjaehrt kleinesPfandrecht : Wertung) : Wertung :=
  Wertung.oder (Wertung.oder bestehtNicht dauerndNichtAusuebbar) (Wertung.oder verjaehrt kleinesPfandrecht)

/-- § 131 Abs 2 Satz 1: „soweit“ — gegenstandslos ist nur der betroffene Betrag, höchstens der ganze.
    @key 10001941/p131/abs2/satz1 -/
def gegenstandsloserBetrag131 (gesamt betroffen : Nat) : Nat := min betroffen gesamt

/-- § 131 Abs 1: Kann das Grundbuchsgericht die Eintragung (nach §§ 132 bis 135) von Amts wegen löschen? Wenn sie gegenstandslos ist. Bei einer Vormerkung nach
    Abweisung der Rechtfertigung bieten die §§ 130 ff wegen der Abweisung allein keine Grundlage (RS0102184); ist sie aus einem anderen Grund gegenstandslos
    (`gegenstandslos`), sagt der Rechtssatz nichts (`offen`).
    @key 10001941/p131/abs1 -/
def loeschungGegenstandslos131 (gegenstandslos : Wertung) (vormerkungNachAbgewiesenerRechtfertigung : Bool) : Wertung :=
  if vormerkungNachAbgewiesenerRechtfertigung then (if gegenstandslos = .nein then .nein else .offen) else gegenstandslos

/-- Der Wert einer Forderung. -/
inductive Wertangabe131 where
  | euroCent (n : Nat)
  | schillingGroschen (n : Nat)
  deriving DecidableEq, Repr

/-- Vergleich mit einer Grenze in Schilling-Groschen (13,7603 S je Euro). -/
private def bisSchilling (w : Wertangabe131) (grenzeGroschen : Nat) : Bool :=
  match w with
  | .euroCent c => decide (c * 137603 ≤ grenzeGroschen * 10000)
  | .schillingGroschen g => decide (g ≤ grenzeGroschen)

/-- § 131 Abs 2 lit c (Abs 4: auch mit angemerktem Aufrechterhaltungsantrag): Ist das Recht wegen geringen Wertes gegenstandslos?
    Seit 1. Mai 2012 ein Pfandrecht bis 1 000 Euro, das mehr als 40 Jahre vor der Prüfung eingetragen wurde; davor jedes Recht mit lediglich wirtschaftlichem Wert
    (`lediglichWirtschaftlich`, Wertung) bis 1 500 S (ab 1. August 1989) oder 1 000 S (ab 1. April 1976), bei wiederkehrenden Leistungen 500 S oder 300 S jährlich,
    bei Eintragung vor dem 1. Mai 1945.
    @key 10001941/p131/abs2/litc
    @key 10001941/p131/abs4 -/
def pfandrechtKlein131 (istPfandrecht wiederkehrend : Bool) (lediglichWirtschaftlich : Wertung) (wert : Wertangabe131) (eintragung pruefung : Datum) : Wertung :=
  if neuesRecht .mai2012 pruefung then
    if !istPfandrecht then .nein else
      .ofBool ((match wert with
        | .euroCent c => decide (c ≤ 100000)
        | .schillingGroschen g => decide (g * 10000 ≤ 100000 * 137603)) && Datum.lt (Datum.plusJahre eintragung 40) pruefung)
  else if !neuesRecht .april1976 pruefung then .offen
  else
    let grenze := if neuesRecht .august1989 pruefung then (if wiederkehrend then 50000 else 150000) else (if wiederkehrend then 30000 else 100000)
    Wertung.und lediglichWirtschaftlich (.ofBool (bisSchilling wert grenze && Datum.lt eintragung ⟨1945, 5, 1⟩))

/-- § 131 Abs 3: Braucht es zur Löschung eines Pfandrechtes nach lit c die Zustimmung des Eigentümers (§ 469 ABGB)? Nein; sonst sagt Abs 3 nichts.
    @key 10001941/p131/abs3 -/
def zustimmungEigentuemerNoetig131 (nachLitC pfandrecht : Bool) : Wertung := if nachLitC && pfandrecht then .nein else .offen

/-! ## § 132 -/

/-- § 132 Abs 1: Soll das Gericht das Verfahren einleiten? Wenn besondere äußere Umstände hinreichenden Anlass geben und Grund zur Annahme der Gegenstandslosigkeit
    besteht; sonst sagt Abs 1 nichts.
    @key 10001941/p132/abs1 -/
def einleitenSoll132 (besonderePlausibleUmstaende grundZurAnnahme : Wertung) : Wertung :=
  match Wertung.und besonderePlausibleUmstaende grundZurAnnahme with
  | .ja => .ja
  | _ => .offen

/-- § 132 Abs 2: Ist die Entscheidung über Einleitung und Durchführung anfechtbar? Nein, das Gericht entscheidet nach freiem Ermessen.
    @key 10001941/p132/abs2 -/
def anfechtbar132 (entscheidungUeberEinleitungOderDurchfuehrung : Bool) : Wertung :=
  if entscheidungUeberEinleitungOderDurchfuehrung then .nein else .offen

/-! ## Sätze -/

/-- § 130. -/
theorem unzulaessig130_beispiele :
    loeschungUnzulaessig130 false .ja = .nein ∧ loeschungUnzulaessig130 true .ja = .ja ∧ loeschungUnzulaessig130 true .offen = .offen ∧
      loeschungUnzulaessig130 true .nein = .nein ∧ antragsrecht130 = .nein := by decide

/-- § 131 Abs 1 und 2. -/
theorem gegenstandslos131_beispiele :
    gegenstandslos131 .nein .nein .ja .nein = .ja ∧ gegenstandslos131 .ja .nein .nein .nein = .ja ∧ gegenstandslos131 .nein .ja .nein .nein = .ja ∧
      gegenstandslos131 .nein .nein .nein .ja = .ja ∧ gegenstandslos131 .nein .nein .nein .nein = .nein ∧
      gegenstandslos131 .offen .nein .nein .nein = .offen ∧ loeschungGegenstandslos131 .ja false = .ja ∧ loeschungGegenstandslos131 .ja true = .offen ∧
      loeschungGegenstandslos131 .offen false = .offen ∧ loeschungGegenstandslos131 .nein true = .nein ∧ loeschungGegenstandslos131 .offen true = .offen := by decide

/-- § 131 Abs 2: „soweit“. -/
theorem gegenstandsloserBetrag131_beispiele :
    gegenstandsloserBetrag131 1000 300 = 300 ∧ gegenstandsloserBetrag131 1000 1000 = 1000 ∧ gegenstandsloserBetrag131 1000 2000 = 1000 := by decide

/-- § 131 Abs 2 lit c, geltende Fassung: beide Grenzen (1 000 Euro, mehr als 40 Jahre). -/
theorem pfandrechtKlein131_beispiele :
    pfandrechtKlein131 true false .ja (.euroCent 100000) ⟨1980, 1, 1⟩ ⟨2024, 1, 1⟩ = .ja ∧
      pfandrechtKlein131 true false .ja (.euroCent 100001) ⟨1980, 1, 1⟩ ⟨2024, 1, 1⟩ = .nein ∧
      pfandrechtKlein131 true false .ja (.euroCent 1) ⟨1984, 1, 1⟩ ⟨2024, 1, 1⟩ = .nein ∧
      pfandrechtKlein131 true false .ja (.euroCent 1) ⟨1983, 12, 31⟩ ⟨2024, 1, 1⟩ = .ja ∧
      pfandrechtKlein131 false false .ja (.euroCent 1) ⟨1900, 1, 1⟩ ⟨2024, 1, 1⟩ = .nein ∧
      pfandrechtKlein131 true false .ja (.schillingGroschen 1376030) ⟨1960, 1, 1⟩ ⟨2024, 1, 1⟩ = .ja ∧
      pfandrechtKlein131 true false .ja (.schillingGroschen 1376031) ⟨1960, 1, 1⟩ ⟨2024, 1, 1⟩ = .nein := by decide

/-- § 131 Abs 2 lit c, frühere Fassungen: Stichtage, Schillinggrenzen, die Wertung ‚lediglich wirtschaftlich‘ und der 1. Mai 1945. -/
theorem pfandrechtKlein131_alt :
    pfandrechtKlein131 false false .ja (.schillingGroschen 150000) ⟨1945, 4, 30⟩ ⟨2012, 4, 30⟩ = .ja ∧
      pfandrechtKlein131 false false .ja (.schillingGroschen 150001) ⟨1945, 4, 30⟩ ⟨2012, 4, 30⟩ = .nein ∧
      pfandrechtKlein131 false false .ja (.schillingGroschen 150000) ⟨1945, 5, 1⟩ ⟨2012, 4, 30⟩ = .nein ∧
      pfandrechtKlein131 false true .ja (.schillingGroschen 50000) ⟨1940, 1, 1⟩ ⟨1989, 8, 1⟩ = .ja ∧
      pfandrechtKlein131 false true .ja (.schillingGroschen 50001) ⟨1940, 1, 1⟩ ⟨1989, 8, 1⟩ = .nein ∧
      pfandrechtKlein131 false false .ja (.schillingGroschen 100000) ⟨1940, 1, 1⟩ ⟨1989, 7, 31⟩ = .ja ∧
      pfandrechtKlein131 false false .ja (.schillingGroschen 100001) ⟨1940, 1, 1⟩ ⟨1989, 7, 31⟩ = .nein ∧
      pfandrechtKlein131 false true .ja (.schillingGroschen 30000) ⟨1940, 1, 1⟩ ⟨1989, 7, 31⟩ = .ja ∧
      pfandrechtKlein131 false true .ja (.schillingGroschen 30001) ⟨1940, 1, 1⟩ ⟨1989, 7, 31⟩ = .nein ∧
      pfandrechtKlein131 false false .ja (.euroCent 10900) ⟨1940, 1, 1⟩ ⟨2008, 1, 1⟩ = .ja ∧
      pfandrechtKlein131 false false .ja (.euroCent 10901) ⟨1940, 1, 1⟩ ⟨2008, 1, 1⟩ = .nein ∧
      pfandrechtKlein131 false false .ja (.schillingGroschen 1) ⟨1940, 1, 1⟩ ⟨1976, 3, 31⟩ = .offen ∧
      pfandrechtKlein131 false false .ja (.schillingGroschen 100000) ⟨1940, 1, 1⟩ ⟨1976, 4, 1⟩ = .ja ∧
      pfandrechtKlein131 false false .nein (.schillingGroschen 1) ⟨1940, 1, 1⟩ ⟨2000, 1, 1⟩ = .nein ∧
      pfandrechtKlein131 false false .offen (.schillingGroschen 1) ⟨1940, 1, 1⟩ ⟨2000, 1, 1⟩ = .offen ∧
      pfandrechtKlein131 false false .offen (.schillingGroschen 150001) ⟨1940, 1, 1⟩ ⟨2000, 1, 1⟩ = .nein := by decide

/-- § 131 Abs 3 und § 132. -/
theorem zustimmung131_und_einleitung132 :
    zustimmungEigentuemerNoetig131 true true = .nein ∧ zustimmungEigentuemerNoetig131 true false = .offen ∧ zustimmungEigentuemerNoetig131 false true = .offen ∧
      einleitenSoll132 .ja .ja = .ja ∧ einleitenSoll132 .ja .nein = .offen ∧ einleitenSoll132 .nein .ja = .offen ∧ einleitenSoll132 .offen .ja = .offen ∧
      anfechtbar132 true = .nein ∧ anfechtbar132 false = .offen := by decide

end AustrianLawLean.GBG.Bereinigung
