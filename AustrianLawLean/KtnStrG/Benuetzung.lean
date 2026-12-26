import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Straßengesetz 2017: Öffentlichkeit, Auflassung, Sperren, Zufahrten und Sonderbenützung (§§ 2, 6 Abs 4, 35, 55, 56 Abs 1 und 3, 57)

Fassung: RIS, Landesrecht Kärnten, Stichtag 25. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000303. § 2 `LKT40011335`, § 55 `LKT40011388`
und § 57 `LKT40011390` (gültig ab 10. 3. 2017), § 6 `LKT40018175`, § 35 `LKT40018189` und § 56 `LKT40018196` (ab 1. 7. 2023).
Zitate (RIS, Landesrecht Kärnten):
* **§ 2 Abs 1 lit b Z 3:** „der Gemeingebrauch muss durch einen Zeitraum von mindestens 30 Jahren ausgeübt worden sein;“
* **§ 2 Abs 4:** „Privatrechte, welche den Gemeingebrauch beeinträchtigen, können an öffentlichen Straßen nicht begründet werden. An Straßengrundflächen öffentlicher Straßen der im Abs. 1 lit. a angeführten Art kann Eigentum im Weg der Ersitzung nicht erworben werden.“
* **§ 2 Abs 6:** „Die Öffentlichkeit einer Straße endet a) bei Straßen im Sinne des Abs. 1 lit. a mit der Auflassung als öffentliche Straße, b) bei Straßen im Sinne des Abs. 1 lit. b, wenn ein allgemeines dringendes Verkehrsbedürfnis für die Straße nicht mehr besteht.“
* **§ 6 Abs 4:** „Werden Grundflächen aufgelassener öffentlicher Straßen (Straßenteile) veräußert, so sind die Eigentümer der an die aufgelassene öffentliche Straße oder den aufgelassenen Straßenteil angrenzenden Grundstücke vor anderen Bewerbern unter sonst gleichen Voraussetzungen zu berücksichtigen.“
* **§ 35 Abs 1:** „Die Landesregierung kann die Schließung einer Landesstraße während des Winters verfügen (Wintersperre), wenn in dieser Zeit ein erheblicher Verkehr auf dieser Straße nicht besteht und die Offenhaltung der Straße unverhältnismäßig hohe Kosten durch Schneeräumung verursachen würde. Die Wintersperre von Gemeinde- und Verbindungsstraßen hat durch den Bürgermeister zu erfolgen.“
* **§ 35 Abs 2:** „Die zuständige Straßenverwaltung kann die gänzliche oder teilweise Schließung einer Straße verfügen, wenn infolge Tauwetters erhebliche Schäden an der Straße zu erwarten sind, die unverhältnis-mäßige Kosten verursachen würden und ein erheblicher Verkehr auf dieser Straße nicht besteht.“
* **§ 55 Abs 1:** „Das Überfahren der Straßenränder und Straßengräben außerhalb befahrbarer Abzweigungen ist verboten.“
* **§ 55 Abs 3:** „Im Ortsgebiet (§ 7 Abs. 2) darf bei Landesstraßen B (Anlage II) die Straßenverwaltung die Zustimmung nur erteilen, wenn unter Berücksichtigung der Leistungsfähigkeit und der künftigen Entwicklung für die Landesstraße B keine Nachteile zu erwarten sind und der Erhalter dieser Straßen- und Weganschlüsse sämtliche Kosten einschließlich allfälliger Änderungen trägt.“
* **§ 55 Abs 4:** „Auf Landesstraßen B (Anlage II) außerhalb von Ortsgebieten (§ 7 Abs. 2) sind zusätzliche Anschlüsse von nicht öffentlichen Straßen und Wegen sowie Zu- und Abfahrten zu einzelnen Grund-stücken unzulässig; die Straßenverwaltung kann jedoch dann, wenn die Aufschließung einer Liegenschaft nur über die Landesstraße B in wirtschaftlich vertretbarer Weise erfolgen kann, die Zustimmung für diesen Anschluss auf Kosten des Anschlusswerbers erteilen, soweit dadurch für die Leistungsfähigkeit der Landesstraße B unter Berücksichtigung der künftigen Verkehrsentwicklung keine Nachteile zu erwarten sind.“
* **§ 56 Abs 1:** „Die Leitung von Dach- und Brunnenwasser, gesammeltem Niederschlagswasser, Wasser aus Entwässerungsanlagen, Jauche und sonstigem Unrat auf die Straße oder in die Straßenentwässerungs-anlagen ist verboten. Von Dächern stammender Schnee ist vom Hauseigentümer unverzüglich von der Straße zu entfernen.“
* **§ 57 Abs 3 lit a:** „Schäden an der Straße nicht zu befürchten sind oder künftige Bauvorhaben an der Straße sowie die Erhaltung der Straße nicht erheblich erschwert würden;“
* **§ 57 Abs 3 lit e:** „eine wesentliche Beeinträchtigung des Gemeingebrauchs entsprechend dem Umfang der Nutzung der Straße nicht zu befürchten ist.“
* **§ 57 Abs 4 Satz 2:** „Für Sonderbenützungen von Straßengrund zum Zweck der Wasser-versorgung und der Abwasserentsorgung darf von der in Betracht kommenden Straßenverwaltung (§ 63) in einer Vereinbarung nach Abs. 1 kein Entgelt vorgesehen werden.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 25. 12. 2026: `LStG Krnt 2017` §§ 6, 35, 55, 56 und 57 je 0 Treffer; § 2 ein Treffer (Ra 2018/06/0263,
25. 10. 2019, ECLI:AT:VWGH:2019:RA2018060263.L01: Wer nicht Eigentümer ist, hat im Verfahren auf Öffentlichkeitserklärung keine
Parteistellung; hier nicht gerechnet). OGH zu § 57 (Normsuche und Suchworte ‚Sonderbenützung‘) ohne Treffer. Die Rechtsprechung zur
Vorgängerfassung LStG Krnt 1991 wurde nicht gesichtet.

LVwG Kärnten (Volltext gelesen; beide ergingen zu § 2 Abs 1 lit b, die Funktionen `stillschweigendGewidmet` und
`nochOeffentlich`):

* **LVwG Kärnten 10. 9. 2024, KLVwG-400/2/2024** (Beschluss, Zurückverweisung): »Die Feststellung der Öffentlichkeit gemäß § 2 Abs. 1 lit. b K-StrG 2017 setzt voraus, dass sämtliche dort genannten Tatbestandselemente erfüllt sind.« (`ECLI:AT:LVWGKA:2024:KLVwG.400.2.2024`)
  Die Benützung durch Benützungsberechtigte ist nach der Entscheidung kein allgemeiner Verkehr.
* **LVwG Kärnten 13. 7. 2022, KLVwG-1740/12/2021**: »Ein dringendes Verkehrsbedürfnis zugunsten der Allgemeinheit liegt darüber hinaus nur dann vor, wenn eine Straße zumindest für einen – wenn auch verhältnismäßig kleinen- Teil der Bevölkerung unbedingt (zwingend) erforderlich ist« (`ECLI:AT:LVWGKA:2022:KLVwG.1740.12.2021`).
  Das Modell behandelt das dringende Verkehrsbedürfnis als Wertung. § 6 Abs 1 (Auflassung) verweist nach der Entscheidung nur
  auf ausdrücklich gewidmete Straßen.
* Die Entscheidung KLVwG-1818/9/2018 (11. 10. 2018) betrifft die Parteistellung bei einer Auflassungsverordnung; hier nicht gerechnet.

## Geltungsbeginn

Die Funktionen nehmen den Tag (`tag`) und sagen davor `none`: §§ 2, 55 und 57 ab 10. 3. 2017 (K-StrG 2017), §§ 6, 35 und 56 in der
Fassung ab 1. 7. 2023. Frühere Fassungen und das Straßengesetz vor 2017 sind nicht ausgewertet. Die 30 Jahre des § 2 können vor 2017
begonnen haben; gefragt wird nur, wie heute zu entscheiden ist.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **§ 57 Abs 3 lit a („oder“):** Nach dem Wortlaut genügt es, dass Schäden nicht zu befürchten sind **oder** die Bauvorhaben nicht
  erschwert würden; lit a kann auch als Verbot beider Nachteile gemeint sein. `sonderbenuetzungSchadenfrei` antwortet nur dann mit Ja oder
  Nein, wenn beide Lesarten übereinstimmen, sonst `offen`.

## Befunde

* **Am ausdrücklich gewidmeten Straßengrund kann während der Widmung niemand Eigentum ersitzen (`ersitzung_ausgeschlossen`).**
* **Die stillschweigende Widmung braucht unter anderem 30 Jahre Übung; 29 Jahre reichen nie (`unter_dreissig_jahren_keine_widmung`).**

## Nicht modelliert

* § 2 Abs 2, 3, 5 und 7 (Art der Benützung, Grundbuch, Zuständigkeit); § 6 Abs 1 bis 3 (Verfahren, Überlassung, Rekultivierung).
* § 35 Abs 3 (Benachrichtigung, Hinweis); § 55 Abs 2 Weisungen über die Ausführung.
* § 57 Abs 1 Sätze 2 und 3 und Abs 3 lit b bis d (Vertragsinhalt); § 58 (Abgaben, Gebrauchsabgabengesetz).
* Die Strafe: § 72 Abs 1 lit a erfasst Zuwiderhandlungen gegen die §§ 47 bis 56 (`KtnStrG.Strafen`); § 57 ist dort nicht genannt.

Zuordnung der übrigen Stellen:
* @nicht-modelliert 20000303/p2/abs2: Begriff und Grundsatz zu Art der Benützung, Grundbuch und Privatrechten; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p2/abs3: Begriff und Grundsatz zu Art der Benützung, Grundbuch und Privatrechten; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p2/abs5: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p6/abs2: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p57/abs1: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p57/abs3/litb: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p57/abs3/litc: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p57/abs3/litd: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p35/abs3: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p2/abs7: Zuständigkeit und Verfahren, in diesem Paket nicht modelliert
* @nicht-modelliert 20000303/p6/abs1: Zuständigkeit und Verfahren, in diesem Paket nicht modelliert
* @nicht-modelliert 20000303/p6/abs3: Rekultivierungspflicht; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p57/abs3/satz1: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p57/abs3/lite: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
-/

-- Modultabelle: §§ 2, 6, 35, 55, 56, 57 Kärntner Straßengesetz 2017 (stillschweigende Widmung, Vorrang der Anrainer, Winter- und Tauwettersperre, Zufahrten, Ableitungsverbot, Sonderbenützung) | `ersitzung_ausgeschlossen`, `unter_dreissig_jahren_keine_widmung`

namespace AustrianLawLean.KtnStrG.Benuetzung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Inkrafttreten K-StrG 2017 (§§ 2, 55, 57). -/
def ab2017 : Datum := ⟨2017, 3, 10⟩
/-- Inkrafttreten der Fassung LGBl. Nr. 44/2023 (§§ 6, 35, 56). -/
def ab2023 : Datum := ⟨2023, 7, 1⟩

/-- Wert nur ab dem Geltungsbeginn `ab`, sonst `none`. -/
def seit {α : Type} (ab tag : Datum) (x : α) : Option α := if tag.lt ab then none else some x

/-- **§ 2 Abs 1 lit b**: Stillschweigende Widmung durch langjährige Übung. `jedermann`: dem allgemeinen Verkehr ohne Beschränkung auf
    einen Kreis (Z 1); `ohneBewilligung`: Benützung unabhängig von einer Bewilligung des Verfügungsberechtigten (Z 2); `jahre`: volle Jahre
    des Gemeingebrauchs (Z 3); `dringend`: dringendes Verkehrsbedürfnis der Allgemeinheit (Z 4). Ob die Widmung besteht, entscheidet die
    Straßenbehörde (Abs 7).
    @key 20000303/p2/abs1 -/
def stillschweigendGewidmet (tag : Datum) (jedermann ohneBewilligung : Bool) (jahre : Nat) (dringend : Wertung) : Option Wertung :=
  seit ab2017 tag (if jedermann ∧ ohneBewilligung ∧ 30 ≤ jahre then dringend else .nein)

/-- Die Art der öffentlichen Straße nach § 2 Abs 1. -/
inductive Widmung where
  /-- lit a: durch Erklärung. -/
  | ausdruecklich
  /-- lit b: durch langjährige Übung. -/
  | stillschweigend
  deriving DecidableEq, Repr

/-- **§ 2 Abs 4 Satz 2**: Kann Eigentum am Straßengrund ersessen werden, solange die Straße gewidmet ist? Bei Straßen nach lit a nicht. Ob eine
    vor der Widmung vollendete Ersitzung wirkt, sagt der Satz nicht. Für lit b sagt der Satz nichts
    (`none`).
    @key 20000303/p2/abs4/satz2 -/
def ersitzbar (tag : Datum) (w : Widmung) : Option (Option Bool) :=
  seit ab2017 tag (match w with | .ausdruecklich => some false | .stillschweigend => none)

/-- **§ 2 Abs 4 Satz 1**: Kann an einer öffentlichen Straße ein Privatrecht begründet werden? Ein Recht, das den Gemeingebrauch
    beeinträchtigt, nicht (`nein`); sonst sagt der Satz nichts (`offen`). Er gilt für beide Arten der Widmung. Ob Eigentum durch
    Ersitzung den Gemeingebrauch beeinträchtigt, sagt der Satz nicht (dafür Satz 2, `ersitzbar`).
    @key 20000303/p2/abs4/satz1 -/
def privatrechtBegruendbar (tag : Datum) (beeintraechtigtGemeingebrauch : Wertung) : Option Wertung :=
  seit ab2017 tag (match beeintraechtigtGemeingebrauch with | .ja => .nein | _ => .offen)

/-- **§ 2 Abs 6**: Ist die Straße noch öffentlich? lit a: bis zur Auflassung (`aufgelassen`); lit b: solange ein allgemeines dringendes
    Verkehrsbedürfnis besteht.
    @key 20000303/p2/abs6 -/
def nochOeffentlich (tag : Datum) (w : Widmung) (aufgelassen : Bool) (beduerfnis : Wertung) : Option Wertung :=
  seit ab2017 tag (match w with
    | .ausdruecklich => if aufgelassen then .nein else .ja
    | .stillschweigend => beduerfnis)

/-- **§ 6 Abs 4**: Ist der Anrainer vor einem anderen Bewerber zu berücksichtigen? Nur wenn er angrenzt, der andere nicht und die
    übrigen Voraussetzungen gleich sind (`sonstGleich`). `none`: Der Absatz sagt nichts.
    @key 20000303/p6/abs4 -/
def anrainerVorrang (tag : Datum) (grenztAn andererGrenztAn : Bool) (sonstGleich : Wertung) : Option (Option Bool) :=
  seit ab2023 tag (
    if grenztAn ∧ !andererGrenztAn ∧ sonstGleich = .ja then some true else none)

/-! ## Sperren (§ 35) -/

/-- Die Straßengruppe, soweit die §§ 35 und 57 sie unterscheiden. -/
inductive Gruppe where
  | landesstrasse
  | gemeindestrasse
  | verbindungsstrasse
  | eisenbahnzufahrtsstrasse
  deriving DecidableEq, Repr

/-- Wer eine Wintersperre verfügt. -/
inductive Organ where
  | landesregierung
  | buergermeister
  deriving DecidableEq, Repr

/-- **§ 35 Abs 1 Satz 1 und 2**: Zuständigkeit für die Wintersperre; für Eisenbahnzufahrtsstraßen nennt Abs 1 keine (`none`).
    @key 20000303/p35/abs1/satz2 -/
def wintersperreOrgan (tag : Datum) (g : Gruppe) : Option (Option Organ) :=
  seit ab2023 tag (match g with
    | .landesstrasse => some .landesregierung
    | .gemeindestrasse => some .buergermeister
    | .verbindungsstrasse => some .buergermeister
    | .eisenbahnzufahrtsstrasse => none)

/-- **§ 35 Abs 1 Satz 1**: Darf die Straße im Winter gesperrt werden? Beides: kein erheblicher Verkehr (`verkehr` verneint) und
    unverhältnismäßig hohe Räumkosten. Die Straßengruppe wird nicht geprüft.
    @key 20000303/p35/abs1/satz1 -/
def wintersperreMoeglich (tag : Datum) (erheblicherVerkehr unverhaeltnismaessigeKosten : Wertung) : Option Wertung :=
  seit ab2023 tag (Wertung.und (Wertung.nicht erheblicherVerkehr) unverhaeltnismaessigeKosten)

/-- **§ 35 Abs 2 Satz 1**: Tauwettersperre: erhebliche Schäden mit unverhältnismäßigen Kosten infolge Tauwetters und kein erheblicher
    Verkehr.
    @key 20000303/p35/abs2/satz1 -/
def tauwettersperreMoeglich (tag : Datum) (schaedenMitKosten erheblicherVerkehr : Wertung) : Option Wertung :=
  seit ab2023 tag (Wertung.und schaedenMitKosten (Wertung.nicht erheblicherVerkehr))

/-- Die Zwecke, für die Ausnahmen von der Tauwettersperre vorzusehen sind (§ 35 Abs 2 Z 1 bis 10, dazu die aufgeschlossenen
    Liegenschaftseigentümer). `sonstiger`: ein nicht genannter Zweck. -/
inductive Zweck where
  | aufgeschlosseneEigentuemer
  | sicherheitUndRettung
  | strassenUndWirtschaftsdienst
  | bundesheer
  | stoerungsbehebung
  | oeffentlicherVerkehr
  | beherbergungsgaeste
  | frischmilch
  | tierbehandlung
  | viehUndFutter
  | lebensmittel
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 35 Abs 2 Satz 2**: Gehört der Zweck zu den „insbesondere“ vorzusehenden Ausnahmen? `ja` für die genannten (nach Maßgabe der
    örtlichen Verhältnisse, also ohne Anspruch im Einzelfall); für andere `offen`, weil die Aufzählung nicht abschließend ist.
    @key 20000303/p35/abs2/satz2
    @key 20000303/p35/abs2/z1
    @key 20000303/p35/abs2/z2
    @key 20000303/p35/abs2/z3
    @key 20000303/p35/abs2/z4
    @key 20000303/p35/abs2/z5
    @key 20000303/p35/abs2/z6
    @key 20000303/p35/abs2/z7
    @key 20000303/p35/abs2/z8
    @key 20000303/p35/abs2/z9
    @key 20000303/p35/abs2/z10 -/
def ausnahmeGenannt (tag : Datum) (z : Zweck) : Option Wertung :=
  seit ab2023 tag (if z = .sonstiger then .offen else .ja)

/-! ## Zufahrten (§ 55) -/

/-- **§ 55 Abs 1**: Überfahren der Straßenränder und Gräben außerhalb befahrbarer Abzweigungen ist verboten. `true` = nach diesem
    Absatz nicht verboten.
    @key 20000303/p55/abs1 -/
def ueberfahrenNichtVerboten (tag : Datum) (ueberRandOderGraben befahrbareAbzweigung : Bool) : Option Bool :=
  seit ab2017 tag (!ueberRandOderGraben || befahrbareAbzweigung)

/-- Wo die neue Abzweigung liegen soll. -/
inductive Ort where
  /-- Landesstraße B im Ortsgebiet. -/
  | landesstrasseBImOrt
  /-- Landesstraße B außerhalb des Ortsgebiets. -/
  | landesstrasseBAusserorts
  /-- Jede andere öffentliche Straße. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 55 Abs 2 bis 4**: Darf die Straßenverwaltung der neuen Abzweigung zu einem Privatgrundstück zustimmen?
    `keineNachteile`: für Leistungsfähigkeit und künftige Entwicklung der Landesstraße B sind keine Nachteile zu erwarten;
    `traegtKosten`: der Erhalter bzw. Anschlusswerber trägt die Kosten; `nurUeberB`: die Aufschließung ist nur über die Landesstraße B in
    wirtschaftlich vertretbarer Weise möglich. `ja` heißt nur: Die Absätze 3 und 4 („darf nur“, „unzulässig … kann jedoch“)
    schließen die Zustimmung nicht aus; einen Anspruch gibt es nicht.
    @key 20000303/p55/abs2
    @key 20000303/p55/abs3
    @key 20000303/p55/abs4/satz1 -/
def abzweigungZustimmungNichtAusgeschlossen (tag : Datum) (o : Ort) (keineNachteile nurUeberB : Wertung) (traegtKosten : Bool) : Option Wertung :=
  seit ab2017 tag (match o with
    | .andere => .ja
    | .landesstrasseBImOrt => if traegtKosten then keineNachteile else .nein
    | .landesstrasseBAusserorts => if traegtKosten then Wertung.und nurUeberB keineNachteile else .nein)

/-- **§ 55 Abs 2 und 5**: Ist die Zustimmung der Straßenverwaltung nötig? Für eine neue Abzweigung und für jede Änderung in der Art der
    Benützung einer bestehenden. `baulicheAbaenderungLandesstrasseB`: bauliche Abänderung eines Anschlusses an eine Landesstraße B
    außerhalb des Ortsgebiets, für die Abs 4 Satz 2 gilt (dann mit `abzweigungZustimmungNichtAusgeschlossen` zu prüfen). `false` heißt nur, dass § 55 keine
    Zustimmung verlangt.
    @key 20000303/p55/abs4/satz2
    @key 20000303/p55/abs5 -/
def abzweigungZustimmungNoetig (tag : Datum) (neu benuetzungGeaendert baulicheAbaenderungLandesstrasseB : Bool) : Option Bool :=
  seit ab2017 tag (neu || benuetzungGeaendert || baulicheAbaenderungLandesstrasseB)

/-! ## Verbotene Maßnahmen (§ 56) -/

/-- Was auf die Straße geleitet wird. -/
inductive Einleitung where
  | dachwasser
  | brunnenwasser
  | gesammeltesNiederschlagswasser
  | entwaesserungsanlage
  | jaucheOderUnrat
  /-- Etwa natürlich abfließendes, nicht gesammeltes Niederschlagswasser. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- **§ 56 Abs 1 Satz 1**: Verboten auf die Straße oder in die Straßenentwässerung: die aufgezählten Wässer, Jauche und Unrat. Für
    anderes sagt der Satz nichts (`none`).
    @key 20000303/p56/abs1/satz1 -/
def einleitungVerboten (tag : Datum) (e : Einleitung) : Option (Option Bool) :=
  seit ab2023 tag (if e = .sonstiges then none else some true)

/-- **§ 56 Abs 1 Satz 2**: Wer hat Schnee, der vom Dach stammt, unverzüglich von der Straße zu entfernen? Der Hauseigentümer; für
    anderen Schnee sagt der Satz nichts.
    @key 20000303/p56/abs1/satz2 -/
def hauseigentuemerMussSchneeEntfernen (tag : Datum) (vomDach : Bool) : Option (Option Bool) :=
  seit ab2023 tag (if vomDach then some true else none)

/-- **§ 56 Abs 3**: Die Behörde hat die unverzügliche Beseitigung zu verfügen, wenn eine Maßnahme nach Abs 1 bis 2a vorgenommen wurde und
    die Straßenverwaltung es beantragt.
    @key 20000303/p56/abs3 -/
def beseitigungZuVerfuegen (tag : Datum) (massnahmeNachAbs1Bis2a antragStrassenverwaltung : Bool) : Option Bool :=
  seit ab2023 tag (massnahmeNachAbs1Bis2a && antragStrassenverwaltung)

/-! ## Sonderbenützung (§ 57) -/

/-- **§ 57 Abs 3 lit a**: Trägt lit a den Abschluss der Vereinbarung? `keineSchaeden`: Schäden an der Straße sind nicht zu befürchten;
    `keineErschwernis`: künftige Bauvorhaben und Erhaltung würden nicht erheblich erschwert. Beide: ja; keine: nein; sonst offen (siehe
    `## Spannungen`).
    @key 20000303/p57/abs3/lita -/
def sonderbenuetzungSchadenfrei (tag : Datum) (keineSchaeden keineErschwernis : Wertung) : Option Wertung :=
  seit ab2017 tag (
    if Wertung.und keineSchaeden keineErschwernis = .ja then .ja
    else if Wertung.oder keineSchaeden keineErschwernis = .nein then .nein
    else .offen)

/-- **§ 57 Abs 2**: Mit wem darf die Vereinbarung über eine Einrichtung abgeschlossen werden, die zu einer Liegenschaft oder Anlage
    gehört? „nur mit dem Eigentümer“: Ohne Eigentum ist ausgeschlossen; `some (some true)` heißt nur, dass Abs 2 nicht
    entgegensteht.
    @key 20000303/p57/abs2 -/
def vereinbarungspartnerNichtAusgeschlossen (tag : Datum) (gehoertZuLiegenschaftOderAnlage istEigentuemer : Bool) : Option (Option Bool) :=
  seit ab2017 tag (if gehoertZuLiegenschaftOderAnlage then some istEigentuemer else none)

/-- **§ 57 Abs 4**: Darf die Straßenverwaltung ein Entgelt vorsehen? Nicht für Wasserversorgung und Abwasserentsorgung; nicht bei
    Gemeindestraßen und Verbindungsstraßen, wenn die Gemeinde eine Gebrauchsabgabe ausschreibt. `none`: Der Absatz sagt dazu nichts (ob ein
    Entgelt vereinbart wird, ist dann Sache der Vereinbarung).
    @key 20000303/p57/abs4 -/
def entgeltVerboten (tag : Datum) (g : Gruppe) (wasserOderAbwasser gebrauchsabgabe : Bool) : Option (Option Bool) :=
  seit ab2017 tag (
    if wasserOderAbwasser ∨ ((g = .gemeindestrasse ∨ g = .verbindungsstrasse) ∧ gebrauchsabgabe) then some true else none)

/-! ## Sätze -/

/-- **Unter 30 Jahren Gemeingebrauch gibt es keine stillschweigende Widmung**, auch bei dringendstem Bedürfnis. -/
theorem unter_dreissig_jahren_keine_widmung (tag : Datum) (h : tag.lt ab2017 = false) (j o : Bool) (n : Nat) (hn : n < 30) (d : Wertung) :
    stillschweigendGewidmet tag j o n d = some .nein := by
  have : ¬ 30 ≤ n := by omega
  simp [stillschweigendGewidmet, seit, h, this]

/-- **Am ausdrücklich gewidmeten Straßengrund ist Ersitzung ausgeschlossen.** -/
theorem ersitzung_ausgeschlossen (tag : Datum) (h : tag.lt ab2017 = false) : ersitzbar tag .ausdruecklich = some (some false) := by
  simp [ersitzbar, seit, h]

/-- **Außerhalb des Ortsgebiets verlangt eine neue Zufahrt zur Landesstraße B mindestens so viel wie im Ortsgebiet:** Was außerorts
    zustimmbar ist, ist es auch innerorts. -/
theorem ausserorts_strenger (tag : Datum) (n u : Wertung) (k : Bool)
    (h : abzweigungZustimmungNichtAusgeschlossen tag .landesstrasseBAusserorts n u k = some .ja) :
    abzweigungZustimmungNichtAusgeschlossen tag .landesstrasseBImOrt n u k = some .ja := by
  simp only [abzweigungZustimmungNichtAusgeschlossen, seit] at h ⊢
  cases hd : tag.lt ab2017 <;> simp only [hd] at h ⊢
  · cases k <;> cases n <;> cases u <;> simp_all [Wertung.und]
  · simp at h

example : privatrechtBegruendbar ⟨2026, 1, 1⟩ .ja = some .nein ∧ privatrechtBegruendbar ⟨2026, 1, 1⟩ .nein = some .offen ∧
    privatrechtBegruendbar ⟨2026, 1, 1⟩ .offen = some .offen ∧ privatrechtBegruendbar ⟨2017, 3, 9⟩ .ja = none := by decide
example : stillschweigendGewidmet ⟨2026, 1, 1⟩ true true 30 .ja = some .ja ∧ stillschweigendGewidmet ⟨2026, 1, 1⟩ true true 29 .ja = some .nein ∧
    stillschweigendGewidmet ⟨2026, 1, 1⟩ false true 50 .ja = some .nein ∧ stillschweigendGewidmet ⟨2026, 1, 1⟩ true false 50 .ja = some .nein ∧
    stillschweigendGewidmet ⟨2026, 1, 1⟩ true true 50 .offen = some .offen ∧ stillschweigendGewidmet ⟨2017, 3, 9⟩ true true 50 .ja = none := by decide
example : ersitzbar ⟨2026, 1, 1⟩ .stillschweigend = some none ∧ nochOeffentlich ⟨2026, 1, 1⟩ .ausdruecklich false .nein = some .ja ∧
    nochOeffentlich ⟨2026, 1, 1⟩ .ausdruecklich true .ja = some .nein ∧ nochOeffentlich ⟨2026, 1, 1⟩ .stillschweigend false .nein = some .nein ∧
    anrainerVorrang ⟨2026, 1, 1⟩ true false .ja = some (some true) ∧ anrainerVorrang ⟨2026, 1, 1⟩ true true .ja = some none ∧
    anrainerVorrang ⟨2026, 1, 1⟩ true false .offen = some none ∧ anrainerVorrang ⟨2023, 6, 30⟩ true false .ja = none := by decide
example : wintersperreOrgan ⟨2026, 12, 1⟩ .landesstrasse = some (some .landesregierung) ∧
    wintersperreOrgan ⟨2026, 12, 1⟩ .gemeindestrasse = some (some .buergermeister) ∧
    wintersperreOrgan ⟨2026, 12, 1⟩ .verbindungsstrasse = some (some .buergermeister) ∧
    wintersperreOrgan ⟨2026, 12, 1⟩ .eisenbahnzufahrtsstrasse = some none ∧ wintersperreOrgan ⟨2023, 6, 30⟩ .landesstrasse = none ∧
    wintersperreMoeglich ⟨2026, 12, 1⟩ .nein .ja = some .ja ∧
    wintersperreMoeglich ⟨2026, 12, 1⟩ .ja .ja = some .nein ∧ wintersperreMoeglich ⟨2026, 12, 1⟩ .nein .nein = some .nein ∧
    tauwettersperreMoeglich ⟨2026, 3, 1⟩ .ja .nein = some .ja ∧ tauwettersperreMoeglich ⟨2026, 3, 1⟩ .ja .ja = some .nein ∧
    ausnahmeGenannt ⟨2026, 3, 1⟩ .frischmilch = some .ja ∧ ausnahmeGenannt ⟨2026, 3, 1⟩ .sonstiger = some .offen := by decide
example : ueberfahrenNichtVerboten ⟨2026, 1, 1⟩ true false = some false ∧ ueberfahrenNichtVerboten ⟨2026, 1, 1⟩ true true = some true ∧
    abzweigungZustimmungNichtAusgeschlossen ⟨2026, 1, 1⟩ .andere .nein .nein false = some .ja ∧
    abzweigungZustimmungNichtAusgeschlossen ⟨2026, 1, 1⟩ .landesstrasseBImOrt .ja .nein true = some .ja ∧
    abzweigungZustimmungNichtAusgeschlossen ⟨2026, 1, 1⟩ .landesstrasseBImOrt .ja .nein false = some .nein ∧
    abzweigungZustimmungNichtAusgeschlossen ⟨2026, 1, 1⟩ .landesstrasseBAusserorts .ja .nein true = some .nein ∧
    abzweigungZustimmungNichtAusgeschlossen ⟨2026, 1, 1⟩ .landesstrasseBAusserorts .ja .ja true = some .ja ∧
    abzweigungZustimmungNoetig ⟨2026, 1, 1⟩ false true false = some true ∧ abzweigungZustimmungNoetig ⟨2026, 1, 1⟩ false false true = some true ∧
    abzweigungZustimmungNoetig ⟨2026, 1, 1⟩ false false false = some false := by decide
example : einleitungVerboten ⟨2026, 1, 1⟩ .dachwasser = some (some true) ∧ einleitungVerboten ⟨2026, 1, 1⟩ .sonstiges = some none ∧
    hauseigentuemerMussSchneeEntfernen ⟨2026, 1, 1⟩ true = some (some true) ∧ hauseigentuemerMussSchneeEntfernen ⟨2026, 1, 1⟩ false = some none ∧
    beseitigungZuVerfuegen ⟨2026, 1, 1⟩ true true = some true ∧ beseitigungZuVerfuegen ⟨2026, 1, 1⟩ true false = some false := by decide
example : sonderbenuetzungSchadenfrei ⟨2026, 1, 1⟩ .ja .ja = some .ja ∧ sonderbenuetzungSchadenfrei ⟨2026, 1, 1⟩ .nein .nein = some .nein ∧
    sonderbenuetzungSchadenfrei ⟨2026, 1, 1⟩ .ja .nein = some .offen ∧ sonderbenuetzungSchadenfrei ⟨2026, 1, 1⟩ .nein .ja = some .offen ∧
    vereinbarungspartnerNichtAusgeschlossen ⟨2026, 1, 1⟩ true false = some (some false) ∧ vereinbarungspartnerNichtAusgeschlossen ⟨2026, 1, 1⟩ false false = some none ∧
    entgeltVerboten ⟨2026, 1, 1⟩ .landesstrasse false true = some none ∧ entgeltVerboten ⟨2026, 1, 1⟩ .gemeindestrasse false true = some (some true) ∧
    entgeltVerboten ⟨2026, 1, 1⟩ .landesstrasse true false = some (some true) := by decide
example : stillschweigendGewidmet ⟨2026, 5, 1⟩ true true 29 .ja = some .nein := unter_dreissig_jahren_keine_widmung _ (by decide) true true 29 (by decide) .ja
example : ersitzbar ⟨2026, 5, 1⟩ .ausdruecklich = some (some false) := ersitzung_ausgeschlossen _ (by decide)
example : abzweigungZustimmungNichtAusgeschlossen ⟨2026, 5, 1⟩ .landesstrasseBImOrt .ja .ja true = some .ja := ausserorts_strenger _ .ja .ja true (by decide)

-- § 2 Abs 4 gilt schon vor dem 1. Juli 2023.
example : privatrechtBegruendbar ⟨2018, 1, 1⟩ .ja = some .nein := by decide

end AustrianLawLean.KtnStrG.Benuetzung
