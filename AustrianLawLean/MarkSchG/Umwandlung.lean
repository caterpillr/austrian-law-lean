import AustrianLawLean.MarkSchG.Widerspruch
import AustrianLawLean.MarkSchG.Durchsetzung

/-!
# Marke: Unionsmarken und internationale Registrierungen (§§ 69a bis 70a MSchG 1970)

Fassung: RIS, geltende Fassung vom 31. Dezember 2026, CC BY 4.0, MSchG (Gesetzesnummer `10002180`): § 69a (`NOR40209589`), § 69b (`NOR40209590`), § 69c (`NOR40208705`), § 69d (`NOR40209591`), § 69e (`NOR40209600`), § 70 (`NOR40194840`), § 70a (`NOR40194841`), § 77c (`NOR40208707`).

Zitate:
* **§ 69a Abs 1 MSchG (Auszug):** „so kann, gestützt auf die Löschungstatbestände der §§ 30 bis 34 und 66 und 66a, die Ungültigkeit der Marke nachträglich festgestellt werden, sofern der Nichtigkeits- oder Verfallsanspruch zum Zeitpunkt des Verzichts oder Erlöschens hätte durchgesetzt werden können.“
* **§ 69c Abs 2 MSchG:** „Betrifft der Umwandlungsantrag eine Marke, die bereits als Unionsmarke eingetragen war, so ist die Marke nicht auf Gesetzmäßigkeit (§ 20) zu prüfen und besteht nach erfolgter Registrierung keine Möglichkeit des Widerspruchs (§ 29a).“
* **§ 70a Abs 2 Satz 1 MSchG:** „Vor Ablauf der Widerspruchsfrist (§ 29a Abs. 2) ist ein Antrag auf Weiterleitung eines Gesuchs auf Teilung einer internationalen Registrierung nicht zulässig.“
* **§ 77c Abs 4 MSchG:** Der Ausschluss vom Widerspruch nach § 69c Abs 2 und § 70 Abs 3 ist „ausschließlich auf nach dem Inkrafttreten dieses Bundesgesetzes veröffentlichte nationale Marken anzuwenden“.

Quelle aller Zitate: RIS, CC BY 4.0.

## Geltung

§ 69a, § 69b, § 69d Abs 1 erster Satz und § 69e gelten in dieser Fassung seit 14. Jänner 2019 (§ 81c Abs 1): `zeitrangNichtigkeit` und `umwandlungUnionsmarke` antworten für frühere Tage offen. § 70a gilt seit 1. Februar 2019 (§ 81b Abs 6). Der Ausschluss vom Widerspruch (BGBl. I Nr. 126/2013, in Kraft 1. Jänner 2014) gilt für seit diesem Tag veröffentlichte Marken (Lesart: der Tag selbst gehört dazu). `MarkSchG.Widerspruch` prüft diesen Ausschluss nicht: er ist hier gerechnet und gilt vor jeder Frist.

## Rechtsprechung

Abfragen `ris.py judikatur "MSchG §N"` mit `--gericht Justiz` (31. Dezember 2026): §§ 69a, 69b, 69c, 69e, 70, 70a je keiner; § 69d zwei Rechtssätze.

* RS0122945 (OGH 17 Ob 22/07w, 2007): »Die ausschließliche Zuständigkeit des Handelsgerichts Wien als Gemeinschaftsmarkengericht für die Erlassung einstweiliger Verfügungen besteht wegen des Vorrangs von § 387 Abs 1 EO ausnahmsweise nicht, wenn die Klage bereits bei einem anderen - wenngleich unzuständigen - inländischen Gericht erhoben wurde.« Zur Gemeinschaftsmarke, nach § 79a heute Unionsmarke; die Funktion rechnet diesen Fall offen.
* RS0122947 (OGH 17 Ob 22/07w, 2007): »Die Parteien können die Zuständigkeit der Gemeinschaftsmarkengerichte nicht durch Vereinbarung abbedingen; auch die Heilung einer aus diesem Grund bestehenden Unzuständigkeit ist nicht möglich.« Nicht modelliert (Verfahrensrecht).

## Spannungen

**Einstweilige Verfügung bei anhängiger Klage.** § 69d Abs 1 Satz 2 nennt die ausschließliche Zuständigkeit ohne Ausnahme; RS0122945 macht eine wegen § 387 Abs 1 EO. Das Modell antwortet dort offen.

## Unionsrecht

Art 139 der Verordnung (EU) 2017/1001 bestimmt, wann eine Unionsmarke oder -anmeldung umgewandelt werden kann (drei Monate, Ausschlüsse in Abs 2), Art 141 Abs 2 und 3 verbietet zusätzliche Formerfordernisse und lässt für Gebühr, Übersetzung und Anschrift eine Frist von mindestens zwei Monaten zu: § 69b entspricht dem. Art 39 und 40 regeln den Zeitrang, auf den § 69a aufbaut. Gelesen am 31. Dezember 2026; keine Funktion rechnet diese Artikel selbst.

## Nicht modelliert

* @nicht-modelliert 10002180/p69/t1: aufgehoben (BGBl. I Nr. 124/2017)
* @nicht-modelliert 10002180/p69a/abs2: Antragsgegner ist der eingetragene Unionsmarkeninhaber, ohne Voraussetzung
* @nicht-modelliert 10002180/p69e/t1: Zuständigkeit des Patentamts für die Vollstreckungsklausel nach Art 110 der Verordnung (EU) 2017/1001
* @nicht-modelliert 10002180/p70a/abs1/satz2: sinngemäße Anwendung von § 23a (Teilung), siehe `MarkSchG.Anmeldung`
* Die Verordnung (EU) 2017/1001 selbst (siehe Unionsrecht) und das Madrider Protokoll.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 69a bis 70a MSchG 1970, OGH RS0122945 | `marke_umwandlung_unionsmarke_beispiele`, `marke_umwandlung_international_beispiele`, `marke_umwandlung_ohne_pruefung_kein_widerspruch`

namespace AustrianLawLean.MarkSchG.Umwandlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn)

def fassung2019 : Datum := ⟨2019, 1, 14⟩

def fassungMadrid2019 : Datum := ⟨2019, 2, 1⟩

/-- Inkrafttreten von BGBl. I Nr. 126/2013. -/
def ausschlussAb : Datum := ⟨2014, 1, 1⟩

/-! ## Unionsmarke -/

/-- § 69a Abs 1: Kann die Ungültigkeit der nationalen (oder international registrierten) Marke nachträglich festgestellt werden? Sie
    wurde für den Zeitrang einer Unionsmarke in Anspruch genommen, wegen Verzichts oder nicht rechtzeitiger Erneuerung gelöscht, und
    der Nichtigkeits- oder Verfallsanspruch wäre damals durchsetzbar gewesen.
    @key 10002180/p69a/abs1 -/
def zeitrangNichtigkeit (antrag : Datum) (zeitrangInAnspruchGenommen geloeschtWegenVerzichtOderNichterneuerung
    damalsDurchsetzbar : Wertung) : Anspruchsfolge :=
  if Datum.lt antrag fassung2019 then .offen
  else folgtWenn (und zeitrangInAnspruchGenommen (und geloeschtWegenVerzichtOderNichterneuerung damalsDurchsetzbar))

/-- Ist der Widerspruch gegen die aus der Umwandlung hervorgegangene Marke nach der Registrierung ausgeschlossen? -/
structure Pruefung where
  /-- § 20: Wird auf Gesetzmäßigkeit geprüft? -/
  gesetzmaessigkeitGeprueft : Wertung
  widerspruchAusgeschlossen : Wertung
  deriving DecidableEq, Repr

/-- Gemeinsame Regel von § 69c und § 70: `schonGeschuetzt` ist die Eigenschaft, die die Prüfung entfallen lässt. Der
    Widerspruchsausschluss gilt nur für seit dem 1. Jänner 2014 veröffentlichte Marken (§ 77c Abs 4); für frühere wird `nein`
    ausgegeben (diese Vorschrift schließt nichts aus). -/
def umwandlungsPruefung (schonGeschuetzt : Wertung) (veroeffentlicht : Datum) : Pruefung :=
  ⟨nicht schonGeschuetzt, if Datum.lt veroeffentlicht ausschlussAb then .nein else schonGeschuetzt⟩

/-- § 69c: Umwandlung einer Unionsmarke. Wie eine nationale Anmeldung; keine Prüfung und kein Widerspruch, wenn die Marke schon als
    Unionsmarke eingetragen war.
    @key 10002180/p69c/abs1
    @key 10002180/p69c/abs2
    @key 10002180/p77c/abs4 -/
def pruefungUnionsmarke (warEingetragen : Wertung) (veroeffentlicht : Datum) : Pruefung :=
  umwandlungsPruefung warEingetragen veroeffentlicht

/-- § 70 Abs 3: Internationale Registrierung: keine Prüfung und kein Widerspruch, wenn bei der Löschung schon eine Erklärung über die
    Schutzgewährung (Regel 18ter Abs 1 oder 2) übermittelt oder die Frist zur Schutzverweigerung ungenützt verstrichen war.
    @key 10002180/p70/abs2
    @key 10002180/p70/abs3 -/
def pruefungInternational (schutzGewaehrt verweigerungsfristVerstrichen : Wertung) (veroeffentlicht : Datum) : Pruefung :=
  umwandlungsPruefung (oder schutzGewaehrt verweigerungsfristVerstrichen) veroeffentlicht

/-- Was bei der Umwandlung einer Unionsmarke in der Frist zu tun ist (§ 69b). -/
structure UnionsPflichten where
  gebuehrenGezahlt : Wertung
  darstellungenVorgelegt : Wertung
  /-- Der Antrag samt Unterlagen ist schon auf Deutsch, oder die Übersetzung liegt vor. -/
  deutschOderUebersetzt : Wertung
  /-- Vertreten nach § 61 oder eine Anschrift im EWR oder in der Schweiz bekannt gegeben. -/
  vertretenOderAnschrift : Wertung
  deriving DecidableEq, Repr

def UnionsPflichten.alle (p : UnionsPflichten) : Wertung :=
  und p.gebuehrenGezahlt (und p.darstellungenVorgelegt (und p.deutschOderUebersetzt p.vertretenOderAnschrift))

/-- § 69b: Ist die Anmeldung aus dem Umwandlungsantrag zurückzuweisen? Alle Handlungen müssen innerhalb von zwei Monaten ab der
    Aufforderung geschehen (`erledigt`: Tag, an dem die letzte erfolgt ist); eine auf Antrag verlängerte Frist gilt (`verlaengertBis`).
    `aufforderung` ist der Tag der Zustellung (Lesart: der Text sagt „nach Aufforderung“). Fällt das Ende, auch das einer vom Amt
    verlängerten Frist, auf einen freien Tag, gilt der nächste Werktag (Art 5 EuFrÜb gilt nach Art 1 Abs 1 lit a auch für Fristen, die
    eine Verwaltungsbehörde festsetzt); beim Karfreitag offen.
    @key 10002180/p69b/t1/satz1
    @key 10002180/p69b/z1
    @key 10002180/p69b/z2
    @key 10002180/p69b/z3
    @key 10002180/p69b/z4
    @key 10002180/p69b/s1 -/
def umwandlungUnionsmarke (aufforderung erledigt : Datum) (verlaengertBis : Option Datum) (p : UnionsPflichten) : Wertung :=
  if Datum.lt aufforderung fassung2019 then .offen
  else
    let rechtzeitig : Wertung := match verlaengertBis with
      | some ende => (Widerspruch.monatsfristEnde ende).rechtzeitig erledigt.toTag
      | none => (Widerspruch.monatsfristEnde (aufforderung.plusMonate 2)).rechtzeitig erledigt.toTag
    nicht (und p.alle rechtzeitig)

/-- § 69d: Welches Gericht? Unionsmarkengericht erster Instanz ist das Handelsgericht Wien; für einstweilige Verfügungen ausschließlich,
    außer die Klage ist schon bei einem anderen inländischen Gericht anhängig (offen, RS0122945). Strafsachen: Landesgericht für
    Strafsachen Wien. -/
inductive Unionssache where
  | klage
  | einstweiligeVerfuegung (klageBeiAnderemInlandsgericht : Bool)
  | strafsache
  deriving DecidableEq, Repr

inductive Gericht where
  | handelsgerichtWien
  | landesgerichtFuerStrafsachenWien
  | offen
  deriving DecidableEq, Repr

/-- @key 10002180/p69d/abs1/satz1
    @key 10002180/p69d/abs1/satz2
    @key 10002180/p69d/abs2 -/
def unionsmarkenGericht : Unionssache → Gericht
  | .klage => .handelsgerichtWien
  | .einstweiligeVerfuegung andere => if andere then .offen else .handelsgerichtWien
  | .strafsache => .landesgerichtFuerStrafsachenWien

/-! ## Internationale Registrierung -/

/-- Der Umwandlungsantrag nach § 70 Abs 1. -/
structure Umwandlungsantrag where
  alsSolcherBezeichnet : Wertung
  nummerEnthalten : Wertung
  bescheinigungDesInternationalenBueros : Wertung
  deutschOderUebersetzt : Wertung
  /-- Innerhalb der (auf Antrag verlängerbaren) Frist von zwei Monaten vorgelegt. -/
  fristgerecht : Wertung
  deriving DecidableEq, Repr

/-- § 70 Abs 1: Ist der Antrag zurückzuweisen, weil er den Voraussetzungen nicht entspricht?
    @key 10002180/p70/abs1/satz1
    @key 10002180/p70/abs1/satz2
    @key 10002180/p70/abs1/z1
    @key 10002180/p70/abs1/z2
    @key 10002180/p70/abs1/s1/satz1
    @key 10002180/p70/abs1/s1/satz2 -/
def umwandlungZurueckzuweisen (a : Umwandlungsantrag) : Wertung :=
  nicht (und a.alsSolcherBezeichnet (und a.nummerEnthalten (und a.bescheinigungDesInternationalenBueros
    (und a.deutschOderUebersetzt a.fristgerecht))))

/-- § 70a Abs 1 und 2: Ist der Antrag auf Weiterleitung eines Teilungsgesuchs zurückzuweisen? Fehlt die Bezeichnung als solcher, die
    Nummer oder die nach Klassen geordnete Liste oder ist er vor Ablauf der Widerspruchsfrist gestellt, so ist er zurückzuweisen. Sind
    diese erfüllt, kommt es noch auf § 23a an (Abs 1 Satz 2, `paragraf23aErfuellt`, hier nicht gerechnet).
    Anträge vor dem 1. Februar 2019: offen.
    @key 10002180/p70a/abs1/satz1
    @key 10002180/p70a/abs2/satz1
    @key 10002180/p70a/abs2/satz2
    @key 10002180/p81b/abs6/satz1
    @key 10002180/p81b/abs6/satz2 -/
def teilungsgesuchZurueckzuweisen (antrag : Datum) (alsSolcherBezeichnet nummerUndListe widerspruchsfristAbgelaufen
    paragraf23aErfuellt : Wertung) : Wertung :=
  if Datum.lt antrag fassungMadrid2019 then .offen
  else nicht (und alsSolcherBezeichnet (und nummerUndListe (und widerspruchsfristAbgelaufen paragraf23aErfuellt)))

/-! ## Sätze -/

/-- Wer nicht auf Gesetzmäßigkeit geprüft wird, gegen den gibt es nach der Registrierung seit 2014 auch keinen Widerspruch. -/
theorem marke_umwandlung_ohne_pruefung_kein_widerspruch (w : Wertung) (d : Datum) (h : Datum.lt d ausschlussAb = false) :
    (pruefungUnionsmarke w d).widerspruchAusgeschlossen = nicht (pruefungUnionsmarke w d).gesetzmaessigkeitGeprueft := by
  simp only [pruefungUnionsmarke, umwandlungsPruefung, h]
  cases w <;> rfl

theorem marke_umwandlung_unionsmarke_beispiele :
    zeitrangNichtigkeit ⟨2026, 1, 2⟩ .ja .ja .ja = .besteht ∧ zeitrangNichtigkeit ⟨2026, 1, 2⟩ .ja .ja .nein = .nichtAusDieser ∧
    zeitrangNichtigkeit ⟨2026, 1, 2⟩ .nein .ja .ja = .nichtAusDieser ∧ zeitrangNichtigkeit ⟨2019, 1, 13⟩ .ja .ja .ja = .offen ∧
    zeitrangNichtigkeit ⟨2019, 1, 14⟩ .ja .ja .ja = .besteht ∧
    pruefungUnionsmarke .ja ⟨2026, 1, 2⟩ = ⟨.nein, .ja⟩ ∧ pruefungUnionsmarke .nein ⟨2026, 1, 2⟩ = ⟨.ja, .nein⟩ ∧
    pruefungUnionsmarke .ja ⟨2013, 12, 31⟩ = ⟨.nein, .nein⟩ ∧ pruefungUnionsmarke .ja ⟨2014, 1, 1⟩ = ⟨.nein, .ja⟩ ∧
    unionsmarkenGericht .klage = .handelsgerichtWien ∧ unionsmarkenGericht (.einstweiligeVerfuegung false) = .handelsgerichtWien ∧
    unionsmarkenGericht (.einstweiligeVerfuegung true) = .offen ∧
    unionsmarkenGericht .strafsache = .landesgerichtFuerStrafsachenWien := by decide

def allesErfuellt : UnionsPflichten := ⟨.ja, .ja, .ja, .ja⟩

theorem marke_umwandlung_frist_beispiele :
    umwandlungUnionsmarke ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ none allesErfuellt = .nein ∧
    umwandlungUnionsmarke ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ none allesErfuellt = .ja ∧
    umwandlungUnionsmarke ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ (some ⟨2026, 6, 2⟩) allesErfuellt = .nein ∧
    umwandlungUnionsmarke ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ (some ⟨2026, 6, 2⟩) allesErfuellt = .ja ∧
    umwandlungUnionsmarke ⟨2026, 3, 2⟩ ⟨2026, 6, 8⟩ (some ⟨2026, 6, 6⟩) allesErfuellt = .nein ∧
    umwandlungUnionsmarke ⟨2026, 3, 2⟩ ⟨2026, 6, 9⟩ (some ⟨2026, 6, 6⟩) allesErfuellt = .ja ∧
    umwandlungUnionsmarke ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ none { allesErfuellt with gebuehrenGezahlt := .nein } = .ja ∧
    umwandlungUnionsmarke ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ none { allesErfuellt with darstellungenVorgelegt := .nein } = .ja ∧
    umwandlungUnionsmarke ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ none { allesErfuellt with deutschOderUebersetzt := .nein } = .ja ∧
    umwandlungUnionsmarke ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ none { allesErfuellt with vertretenOderAnschrift := .nein } = .ja ∧
    umwandlungUnionsmarke ⟨2019, 1, 13⟩ ⟨2019, 2, 1⟩ none allesErfuellt = .offen ∧
    umwandlungUnionsmarke ⟨2019, 1, 14⟩ ⟨2019, 2, 1⟩ none allesErfuellt = .nein := by decide +kernel

def vollAntrag : Umwandlungsantrag := ⟨.ja, .ja, .ja, .ja, .ja⟩

theorem marke_umwandlung_international_beispiele :
    pruefungInternational .ja .nein ⟨2026, 1, 2⟩ = ⟨.nein, .ja⟩ ∧ pruefungInternational .nein .ja ⟨2026, 1, 2⟩ = ⟨.nein, .ja⟩ ∧
    pruefungInternational .nein .nein ⟨2026, 1, 2⟩ = ⟨.ja, .nein⟩ ∧ pruefungInternational .offen .nein ⟨2026, 1, 2⟩ = ⟨.offen, .offen⟩ ∧
    umwandlungZurueckzuweisen vollAntrag = .nein ∧
    umwandlungZurueckzuweisen { vollAntrag with alsSolcherBezeichnet := .nein } = .ja ∧
    umwandlungZurueckzuweisen { vollAntrag with nummerEnthalten := .nein } = .ja ∧
    umwandlungZurueckzuweisen { vollAntrag with bescheinigungDesInternationalenBueros := .nein } = .ja ∧
    umwandlungZurueckzuweisen { vollAntrag with deutschOderUebersetzt := .nein } = .ja ∧
    umwandlungZurueckzuweisen { vollAntrag with fristgerecht := .nein } = .ja ∧
    teilungsgesuchZurueckzuweisen ⟨2026, 1, 2⟩ .ja .ja .ja .ja = .nein ∧ teilungsgesuchZurueckzuweisen ⟨2026, 1, 2⟩ .ja .ja .nein .ja = .ja ∧
    teilungsgesuchZurueckzuweisen ⟨2026, 1, 2⟩ .nein .ja .ja .ja = .ja ∧ teilungsgesuchZurueckzuweisen ⟨2026, 1, 2⟩ .ja .nein .ja .ja = .ja ∧
    teilungsgesuchZurueckzuweisen ⟨2026, 1, 2⟩ .ja .ja .ja .nein = .ja ∧ teilungsgesuchZurueckzuweisen ⟨2026, 1, 2⟩ .ja .ja .ja .offen = .offen ∧
    teilungsgesuchZurueckzuweisen ⟨2019, 1, 31⟩ .ja .ja .ja .ja = .offen ∧
    teilungsgesuchZurueckzuweisen ⟨2019, 2, 1⟩ .ja .ja .ja .ja = .nein := by decide

end AustrianLawLean.MarkSchG.Umwandlung
