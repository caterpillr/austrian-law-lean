import AustrianLawLean.KtnStrG.Enteignung

/-!
# Kärntner Straßengesetz 2017: Pflanzungen, Straßenwasser, Straßenbeitrag, Bausperre und Elementarereignisse (§§ 23, 41, 42, 45, 51)

Fassung: RIS, Landesrecht Kärnten, Stichtag 25. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000303. § 23 `LKT40016639` (gültig ab
1. 1. 2022), § 41 `LKT40011374` und § 51 `LKT40011384` (ab 10. 3. 2017), § 42 `LKT40018192` und § 45 `LKT40018193`
(ab 1. 7. 2023).
Zitate (RIS, Landesrecht Kärnten):
* **§ 23 Abs 2:** „Die Summe der Straßenbeiträge darf 40 vH der für die Aufschließung erforderlichen Herstellungskosten einschließlich der Grunderwerbskosten nicht überschreiten.“
* **§ 23 Abs 5:** „Die Höhe des Straßenbeitrages je Quadratmeter ergibt sich aus der Teilung der Beitragssumme nach Abs. 2 durch die Summe der Quadratmeter aller aufzuschließenden Grundstücke.“
* **§ 23 Abs 8 Satz 1:** „Auf Antrag des Abgabepflichtigen ist der Straßenbeitrag (Abs. 1) bis zum Zeitpunkt der Erteilung der Baubewilligung auf dem Grundstück nach Abs. 3 zu stunden, wenn dieses Grundstück durch einen landwirtschaftlichen Betrieb intensiv genutzt wird oder die Einhebung des Beitrages eine erhebliche Härte bedeuten würde.“
* **§ 41 Abs 1:** „Die fünfjährige Frist kann bei Vorliegen eines Detailprojektes um höchstens fünf Jahre verlängert werden.“
* **§ 41 Abs 5:** „Für die durch die Einschränkung den Beteiligten erwachsenden Nachteile wird keine Entschädigung geleistet.“
* **§ 42 Abs 1 Satz 1:** „Die Eigentümer der an eine öffentliche Straße angrenzenden Grundstücke sind verpflichtet, den Abfluss des Oberflächenwassers von der Straße und das Abräumen des Schnees von der Fahrbahn auf ihren Grund ohne Anspruch auf Entschädigung, die Herstellung von Ableitungsgräben, Sickergräben und dergleichen gegen Entschädigung zu dulden, wenn der Grundeigentümer oder Nutzungsberechtigte durch die Herstellung solcher Anlagen im Ertrag der betroffenen Liegenschaft eine empfindliche Einbuße erleidet.“
* **§ 45 Abs 1 Satz 3:** „Weiters sind die Besitzer bespannter oder unbespannter Lastfuhrwerke, Kraft-fahrzeuge und Wasserfahrzeuge oder von Zugtieren in diesen Gemeinden auf Aufforderung des Bürgermeisters verpflichtet, diese gegen Vergütung zur Durchführung der unaufschiebbaren Arbeiten zeitweise zur Benützung beizustellen, sofern die Fahrzeuge (Tiere) für die Weiterführung des eigenen Wirtschaftsbetriebs entbehrlich sind.“
* **§ 51 Abs 1:** „Die Anpflanzung von Bäumen, Sträuchern und Hecken an öffentlichen Straßen ist – unbeschadet der Bestimmungen des Abs. 2 und des § 44 – nur in einer Entfernung von 4 m vom Straßenrand (§ 7 Abs. 3) gestattet; diese Entfernung kann mit Zustimmung der Straßenverwaltung verringert werden; die Zu-stimmung ist zu erteilen, wenn Interessen der Sicherheit, des Verkehrs oder der künftigen Verkehrs-entwicklung nicht beeinträchtigt werden. Hecken dürfen die Straße um nicht mehr als 1 m überragen und müssen so beschaffen sein, dass der Luftdurchzug durch sie nicht behindert wird.“
* **§ 51 Abs 2:** „Der Grundeigentümer hat in diesem Fall nur dann Anspruch auf Entschädigung, wenn die von ihm geforderten Maßnahmen Obstbäume betreffen.“
* **§ 51 Abs 4:** „Die Bestimmungen der Abs. 1 bis 3 gelten nicht für überregionale Radverkehrswege.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 25. 12. 2026: `LStG Krnt 2017` §§ 23, 42 und 51 je 0 Treffer; §§ 41 und 45 nicht abgefragt.
OGH, VfGH und Entscheidungstexte nicht abgefragt.

## Geltungsbeginn

Die Funktionen nehmen den Tag (`tag`) und sagen davor `none` (Daten oben); frühere Fassungen sind nicht ausgewertet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **§ 41 Abs 1 (Beginn der fünf Jahre):** Abs 1 nennt keinen Beginn. `bausperreGilt` rechnet ab Erlassung und ab Kundmachung und
  antwortet dazwischen `offen`.
* **§ 51 Abs 2 („in diesem Fall“):** Der Satz über die Obstbäume folgt auf den Satz über Sichtbehinderung und Schneeverwehungen. Das
  Modell liest „in diesem Fall“ als diesen Fall; bei Ästen, die nur in die Straße ragen (Satz 1), gibt es nach Satz 1 keine Entschädigung.
* **Gräben ohne „empfindliche Einbuße“ (§ 42 Abs 1):** Der Satz kann heißen, dass Gräben nur bei einer Einbuße geduldet werden
  müssen, dass sie stets gegen Entschädigung zu dulden sind oder dass es die Entschädigung nur bei Einbuße gibt. Das Modell nimmt die
  Duldung an (**Lesart**) und lässt die Entschädigung ohne Einbuße offen; bei Einbuße gebührt sie.

## Befunde

* **Der Straßenbeitrag aller Grundstücke zusammen erreicht nie mehr als 40 % der Kosten, auch bei Rundung je Grundstück
  (`strassenbeitraege_hoechstens`).**
* **Ein überhängender Ast muss auf Verlangen ohne Entschädigung weg, auch beim Obstbaum (außer an überregionalen Radverkehrswegen) (`ueberhang_ohne_entschaedigung`).**

## Nicht modelliert

* § 23 Abs 1, 3, 4, 6, 7 Satz 2 (Ermächtigung, Beitragspflichtige, dingliche Wirkung; die Verordnung selbst), Abs 8 Zinssatz im Einzelnen.
* § 41 Abs 2 Satz 1 (Erforderlichkeit als Wertung), Abs 3, 4 und 6 (Auflage sechs Wochen, Kundmachung, Beseitigung).
* §§ 43 und 44 (Befugnisse der Straßenverwaltung, Grundstreifen und Pflanzungen der Anrainer zu benützen; § 43 nennt einen Streifen von
  1 m); § 42 Abs 2 und 3; § 45 Abs 1 Sätze 1, 2 und 4, Abs 2 und 3 im Einzelnen (nur die Entbehrlichkeit und die Preisbedingung).
* § 46 Abs 1 (Festsetzung der Vergütung) und Abs 2 Sätze 3 bis 5; die Höhe aller Entschädigungen.
* § 51 Abs 1 Satz 3 (hochwüchsige Kulturpflanzen), Abs 2 Satz 5 (fachgerechter Schnitt), Abs 3 Sätze 2 und 3 (Forstrecht).

Zuordnung der übrigen Stellen:
* @nicht-modelliert 20000303/p23/abs1: Ermächtigung der Gemeinde zur Erhebung; die Verordnung selbst ist nicht modelliert
* @nicht-modelliert 20000303/p23/abs3: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p23/abs4: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p23/abs8/satz2: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p41/abs2/satz2: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p41/abs6: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p45/abs1/satz2: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p45/abs3: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p23/abs7/satz2: dingliche Wirkung, keine eigene Rechtsfolge im Modell
* @nicht-modelliert 20000303/p41/abs2/satz1: Erlassungsvoraussetzungen der Verordnung (Wertungen); in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p41/abs3: Verfahrensablauf, in diesem Paket nicht modelliert
* @nicht-modelliert 20000303/p41/abs4: Verfahrensablauf, in diesem Paket nicht modelliert
* @nicht-modelliert 20000303/p42/abs1/satz2: Zuständigkeit für die Entscheidung über Gegenstand und Umfang, nicht modelliert
* @nicht-modelliert 20000303/p42/abs2: Vereinbarung mehrerer Straßenerhalter bzw. Verweis auf Eisenbahn- und Luftfahrtrecht, nicht modelliert
* @nicht-modelliert 20000303/p42/abs3: Vereinbarung mehrerer Straßenerhalter bzw. Verweis auf Eisenbahn- und Luftfahrtrecht, nicht modelliert
* @nicht-modelliert 20000303/p45/abs1/satz1: Verpflichtung zu Hand- und Zugdiensten, Geräten und Liegenschaften; modelliert sind nur Entbehrlichkeit und Preisbedingung
* @nicht-modelliert 20000303/p45/abs1/satz4: Verpflichtung zu Hand- und Zugdiensten, Geräten und Liegenschaften; modelliert sind nur Entbehrlichkeit und Preisbedingung
* @nicht-modelliert 20000303/p45/abs2/satz2: Verpflichtung zu Hand- und Zugdiensten, Geräten und Liegenschaften; modelliert sind nur Entbehrlichkeit und Preisbedingung
* @nicht-modelliert 20000303/p51/abs1/satz3: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p51/abs2/satz5: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p51/abs3/satz2: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p51/abs2/satz4: Verweis auf die Entschädigungsregeln der §§ 37 und 38, hier nicht gerechnet
* @nicht-modelliert 20000303/p51/abs3/satz3: Verweis auf die Entschädigungsregeln der §§ 37 und 38, hier nicht gerechnet
-/

-- Modultabelle: §§ 23, 41, 42, 45, 51 Kärntner Straßengesetz 2017 (Pflanzabstand und Überhang, Straßenwasser, Straßenbeitrag, Bausperre, Leistungen bei Elementarereignissen) | `strassenbeitraege_hoechstens`, `ueberhang_ohne_entschaedigung`

namespace AustrianLawLean.KtnStrG.Pflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)
open AustrianLawLean.KtnStrG.Enteignung (bisEnde)

/-- Inkrafttreten K-StrG 2017 (§§ 41, 51). -/
def ab2017 : Datum := ⟨2017, 3, 10⟩
/-- Inkrafttreten § 23 in der geltenden Fassung. -/
def ab23 : Datum := ⟨2022, 1, 1⟩
/-- Inkrafttreten der Fassung LGBl. Nr. 44/2023 (§§ 42, 45). -/
def ab2023 : Datum := ⟨2023, 7, 1⟩

/-- Wert nur ab dem Geltungsbeginn `ab`, sonst `none`. -/
def seit {α : Type} (ab tag : Datum) (x : α) : Option α := if tag.lt ab then none else some x

/-! ## Pflanzungen (§ 51) -/

/-- Zulässigkeit einer Pflanzung. -/
inductive Pflanzung where
  /-- Ohne Zustimmung erlaubt. -/
  | erlaubt
  /-- Erlaubt, weil die Zustimmung vorliegt. -/
  | erlaubtMitZustimmung
  /-- Nur mit Zustimmung erlaubt; sie liegt nicht vor. -/
  | zustimmungFehlt
  /-- § 51 gilt nicht (überregionaler Radverkehrsweg). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- **§ 51 Abs 1 Satz 1 und Abs 4**: Pflanzung von Bäumen, Sträuchern und Hecken `abstandCm` vom Straßenrand. Ab 400 cm ohne Zustimmung,
    darunter nur mit (**Lesart**: die 4 m selbst sind erlaubt).
    @key 20000303/p51/abs1/satz1
    @key 20000303/p51/abs4 -/
def pflanzung (tag : Datum) (ueberregionalerRadweg zustimmung : Bool) (abstandCm : Nat) : Option Pflanzung :=
  seit ab2017 tag (
    if ueberregionalerRadweg then .nichtErfasst
    else if 400 ≤ abstandCm then .erlaubt
    else if zustimmung then .erlaubtMitZustimmung else .zustimmungFehlt)

/-- **§ 51 Abs 1 Satz 1, Halbsatz 3**: Die Straßenverwaltung hat zuzustimmen, wenn die Interessen der Sicherheit, des Verkehrs und der
    künftigen Verkehrsentwicklung nicht beeinträchtigt werden. `nein` sagt nur, dass keine Pflicht zur Zustimmung besteht.
    @key 20000303/p51/abs1/satz1 -/
def zustimmungZuErteilen (tag : Datum) (sicherheit verkehr entwicklung : Wertung) : Option Wertung :=
  seit ab2017 tag (Wertung.nicht (Wertung.oder sicherheit (Wertung.oder verkehr entwicklung)))

/-- **§ 51 Abs 1 Satz 2 und Abs 4** (für überregionale Radverkehrswege `some none`: § 51 gilt nicht): Hecken dürfen die Straße um höchstens 100 cm überragen und den Luftdurchzug nicht behindern. „überragen“ wird
    als Höhe über der Straßenfläche gelesen (**Lesart**; gemeint sein könnte auch das Hineinragen). `true` heißt nur: Satz 2 ist eingehalten; ob die
    Pflanzung nach Satz 1 eine Zustimmung braucht, sagt `pflanzung`.
    @key 20000303/p51/abs1/satz2 -/
def heckeUeberhangEingehalten (tag : Datum) (ueberregionalerRadweg : Bool) (ueberragtCm : Nat) (luftdurchzugBehindert : Bool) : Option (Option Bool) :=
  seit ab2017 tag (if ueberregionalerRadweg then none else some (decide (ueberragtCm ≤ 100) && !luftdurchzugBehindert))

/-- Warum die Straßenverwaltung Rückschnitt oder Beseitigung verlangt. -/
inductive Anlass where
  /-- Satz 1: Äste oder Wurzeln ragen in die Straße oder dehnen sich im Straßenkörper aus. -/
  | ragtHinein
  /-- Satz 2: Sichtbehinderung oder Schneeverwehungen, ohne Rücksicht auf den Abstand. -/
  | sichtOderSchnee
  deriving DecidableEq, Repr

/-- **§ 51 Abs 2 Satz 3 und Abs 4** (für überregionale Radverkehrswege `some none`): Gebührt Entschädigung für die verlangte Maßnahme? Nur im Fall des Satzes 2 und nur bei Obstbäumen. Satz 3 nennt nur eine notwendige Bedingung („nur dann … wenn“); dass bei Obstbäumen im
    Fall des Satzes 2 Entschädigung gebührt (`some (some true)`), ist eine **Lesart**, die sich auf Satz 4 stützt (§§ 37 und 38 sinngemäß).
    @key 20000303/p51/abs2/satz1
    @key 20000303/p51/abs2/satz2
    @key 20000303/p51/abs2/satz3 -/
def entschaedigungRueckschnitt (tag : Datum) (ueberregionalerRadweg : Bool) (a : Anlass) (obstbaum : Bool) : Option (Option Bool) :=
  seit ab2017 tag (if ueberregionalerRadweg then none else some (match a with | .ragtHinein => false | .sichtOderSchnee => obstbaum))

/-- **§ 51 Abs 3 Satz 1**: Kann die Straßenverwaltung Auslichten oder eine Betriebsweise für den Wald verlangen? Nur innerhalb von 400 cm
    vom äußeren Straßenrand und wenn Straßenerhaltung oder Verkehr es erfordern, nicht an überregionalen Radverkehrswegen (Abs 4).
    @key 20000303/p51/abs3/satz1 -/
def waldAuslichtenVerlangbar (tag : Datum) (ueberregionalerRadweg : Bool) (abstandCm : Nat) (erforderlich : Wertung) : Option Wertung :=
  seit ab2017 tag (if !ueberregionalerRadweg ∧ abstandCm ≤ 400 then erforderlich else .nein)

/-! ## Straßenwasser (§ 42) -/

/-- Was die angrenzenden Eigentümer dulden sollen. -/
inductive Einwirkung where
  /-- Abfluss des Oberflächenwassers und Abräumen des Schnees von der Fahrbahn. -/
  | wasserUndSchnee
  /-- Herstellung von Ableitungs- und Sickergräben. -/
  | graeben
  deriving DecidableEq, Repr

/-- Die Antwort nach § 42 Abs 1. -/
inductive Duldung where
  /-- Zu dulden, ohne Entschädigung. -/
  | ohneEntschaedigung
  /-- Zu dulden, gegen Entschädigung. -/
  | gegenEntschaedigung
  /-- Zu dulden; ob eine Entschädigung gebührt, ist offen. -/
  | entschaedigungOffen
  deriving DecidableEq, Repr

/-- **§ 42 Abs 1 Satz 1**: Duldungspflicht und Entschädigung (siehe `## Spannungen`).
    @key 20000303/p42/abs1/satz1 -/
def wasserDuldung (tag : Datum) (e : Einwirkung) (empfindlicheEinbusse : Wertung) : Option Duldung :=
  seit ab2023 tag (match e with
    | .wasserUndSchnee => .ohneEntschaedigung
    | .graeben => match empfindlicheEinbusse with
      | .ja => .gegenEntschaedigung
      | _ => .entschaedigungOffen)

/-! ## Elementarereignisse (§§ 45, 46) -/

/-- **§ 45 Abs 1 Satz 3**: Muss der Besitzer das Fahrzeug oder Zugtier beistellen? Nur Besitzer in der Gemeinde oder einer
    Nachbargemeinde (`inGemeindeOderNachbargemeinde`, „in diesen Gemeinden“), nur auf Aufforderung des Bürgermeisters, wenn die
    Arbeiten unaufschiebbar sind und es für den eigenen Betrieb entbehrlich ist. `elementarNotfall` fasst Satz 1 zusammen: Die Straße ist
    durch ein Elementarereignis beschädigt oder unbenützbar, sofortige Maßnahmen sind nötig und mit den gewöhnlichen Mitteln der
    Straßenverwaltung nicht ausführbar, die Arbeiten also unaufschiebbar. Gegen Vergütung.
    @key 20000303/p45/abs1/satz3 -/
def fahrzeugBeistellen (tag : Datum) (aufgefordert elementarNotfall inGemeindeOderNachbargemeinde : Bool) (entbehrlich : Wertung) :
    Option Wertung :=
  seit ab2023 tag (if aufgefordert ∧ elementarNotfall ∧ inGemeindeOderNachbargemeinde then entbehrlich else .nein)

/-- **§ 45 Abs 2 Satz 1**: Eigentümer von Baustoffen in der Gemeinde oder einer Nachbargemeinde haben die zur unaufschiebbaren Arbeit
    erforderlichen Baustoffe nur beizustellen, wenn sie am Schadensort nicht zu angemessenen Preisen im freien Verkehr
    erhältlich sind (`elementarNotfall` wie bei `fahrzeugBeistellen`).
    @key 20000303/p45/abs2/satz1 -/
def baustoffeBeistellen (tag : Datum) (aufgefordert elementarNotfall inGemeindeOderNachbargemeinde : Bool)
    (erforderlich amOrtZuAngemessenenPreisen : Wertung) : Option Wertung :=
  seit ab2023 tag (if aufgefordert ∧ elementarNotfall ∧ inGemeindeOderNachbargemeinde
    then Wertung.und erforderlich (Wertung.nicht amOrtZuAngemessenenPreisen) else .nein)

/-! ## Straßenbeitrag (§ 23) -/

/-- **§ 23 Abs 2**: Höchstsumme der Straßenbeiträge in Cent: 40 % der Herstellungs- und Grunderwerbskosten (auf ganze Cent abgerundet,
    **Lesart**). Die Abgabe selbst setzt die Verordnung der Gemeinde voraus.
    @key 20000303/p23/abs2 -/
def hoechstsummeCent (kostenCent : Nat) : Nat := kostenCent * 40 / 100

/-- **§ 23 Abs 5 und 6**: Beitrag eines Grundstücks nach seiner Fläche: Summe durch die Quadratmeter aller aufzuschließenden
    Grundstücke. `none`, wenn die Gesamtfläche null oder kleiner als die Fläche ist. Rundung nach unten ist **Lesart**.
    @key 20000303/p23/abs5
    @key 20000303/p23/abs6 -/
def beitragCent (tag : Datum) (summeCent flaeche gesamtflaeche : Nat) : Option Nat :=
  if tag.lt ab23 ∨ gesamtflaeche = 0 ∨ gesamtflaeche < flaeche then none else some (summeCent * flaeche / gesamtflaeche)

/-- **§ 23 Abs 7 Satz 1**: Vorschreibung erst nach der Herstellung der bewilligten Straße (`hergestellt`: Tag der Fertigstellung).
    Nur diese zeitliche Voraussetzung: `true` sagt nicht, dass der Beitrag (noch) vorgeschrieben werden darf; Verordnung und
    Verjährung sind nicht geprüft.
    @key 20000303/p23/abs7/satz1 -/
def zeitlichFruehestensVorschreibbar (tag : Datum) (hergestellt : Option Datum) : Option Bool :=
  seit ab23 tag (match hergestellt with | none => false | some h => h.lt tag)

/-- **§ 23 Abs 8 Satz 1**: Ist zu stunden (bis zur Baubewilligung)? Antrag, noch keine Baubewilligung, und intensive landwirtschaftliche
    Nutzung oder erhebliche Härte.
    @key 20000303/p23/abs8/satz1 -/
def zuStunden (tag : Datum) (antrag baubewilligt intensivLandwirtschaftlich : Bool) (erheblicheHaerte : Wertung) : Option Wertung :=
  seit ab23 tag (
    if antrag ∧ !baubewilligt then Wertung.oder (Wertung.ofBool intensivLandwirtschaftlich) erheblicheHaerte else .nein)

/-- **§ 23 Abs 8 Sätze 2 und 3**: Beitrag und Stundungszinsen dürfen zusammen nicht höher sein als der Beitrag, der bei Erteilung der
    Baubewilligung vorzuschreiben wäre. Höchste zulässige Zinsen in Cent.
    @key 20000303/p23/abs8/satz3 -/
def hoechstzinsenCent (beitragCent beitragBeiBewilligungCent : Nat) : Nat := beitragBeiBewilligungCent - beitragCent

/-! ## Bausperre für Landesstraßen (§ 41) -/

/-- **§ 41 Abs 1 Satz 2**: Schließt Satz 2 eine Verlängerung um `jahre` nicht aus? Höchstens fünf und nur mit Detailprojekt. `true`
    heißt nur das: Die Voraussetzungen der Verordnung (Abs 2) sind nicht geprüft.
    @key 20000303/p41/abs1 -/
def verlaengerungNichtAusgeschlossen (tag : Datum) (jahre : Nat) (detailprojekt : Bool) : Option Bool :=
  seit ab2017 tag (detailprojekt && decide (jahre ≤ 5))

/-- **§ 41 Abs 1 und 2**: Gilt die Bausperre am `tag`? Fünf Jahre, mit `verlaengerungJahre` (höchstens fünf); ein weggefallener Grund
    verpflichtet zur Aufhebung (`aufgehoben`). Den Beginn der fünf Jahre nennt Abs 1 nicht: `erlassen` ist der Tag der Erlassung,
    `kundgemacht` der Tag der Kundmachung der Verordnung. Vor `erlassen.plusJahre …` und nach der Kundmachung `ja`, nach
    `kundgemacht.plusJahre …` `nein`, dazwischen, am Tag des Fristendes selbst und zwischen Erlassung und Kundmachung `offen`
    (**Lesart** beider Beginne). `none` vor dem 10. 3. 2017, bei mehr als fünf Jahren Verlängerung, vor der Erlassung und wenn die
    Kundmachung vor der Erlassung läge. Eine Verlängerung setzt das Detailprojekt voraus (`verlaengerungNichtAusgeschlossen`);
    das wird hier nicht geprüft.
    @key 20000303/p41/abs1 -/
def bausperreGilt (erlassen kundgemacht : Datum) (verlaengerungJahre : Nat) (aufgehoben : Bool) (tag : Datum) : Option Wertung :=
  if erlassen.lt ab2017 ∨ kundgemacht.lt erlassen ∨ 5 < verlaengerungJahre ∨ tag.lt erlassen then none
  else if aufgehoben then some .nein
  else
    let fruehestesEnde := erlassen.plusJahre (5 + verlaengerungJahre)
    let spaetestesEnde := kundgemacht.plusJahre (5 + verlaengerungJahre)
    some (if tag.lt kundgemacht then .offen else if tag.lt fruehestesEnde then .ja
      else if spaetestesEnde.lt tag then .nein else .offen)

/-- **§ 41 Abs 5**: Entschädigung für die Nachteile durch die Bausperre. Es gibt keine.
    @key 20000303/p41/abs5 -/
def entschaedigungBausperre (tag : Datum) : Option Bool := seit ab2017 tag false

/-! ## Sätze -/

/-- **Die Beiträge nach Fläche übersteigen zusammen nie 40 % der Kosten**, solange die Flächen zusammen die Gesamtfläche nicht
    übersteigen. -/
theorem strassenbeitraege_hoechstens (kosten gesamt : Nat) (h0 : 0 < gesamt) (flaechen : List Nat) (h : flaechen.sum ≤ gesamt) :
    (flaechen.map (fun f => hoechstsummeCent kosten * f / gesamt)).sum ≤ kosten * 40 / 100 := by
  have hilf : ∀ l : List Nat, (l.map (fun f => hoechstsummeCent kosten * f / gesamt)).sum * gesamt ≤ hoechstsummeCent kosten * l.sum := by
    intro l
    induction l with
    | nil => simp
    | cons a l ih =>
      simp only [List.map_cons, List.sum_cons, Nat.add_mul, Nat.mul_add]
      exact Nat.add_le_add (Nat.div_mul_le_self _ _) ih
  have h1 := Nat.le_trans (hilf flaechen) (Nat.mul_le_mul_left _ h)
  exact Nat.le_of_mul_le_mul_right h1 h0

/-- **Für den Rückschnitt eines hineinragenden Astes gibt es nie Entschädigung, auch nicht beim Obstbaum.** -/
theorem ueberhang_ohne_entschaedigung (tag : Datum) (h : tag.lt ab2017 = false) (o : Bool) :
    entschaedigungRueckschnitt tag false .ragtHinein o = some (some false) := by
  simp [entschaedigungRueckschnitt, seit, h]

/-- **Abfluss und Schnee von der Straße sind ohne Entschädigung zu dulden.** Für Eisenbahn- und Luftfahrtgrundstücke gelten nach § 42 Abs 3
    eigene Vorschriften; die Funktion ist für sie nicht gedacht. -/
theorem wasser_und_schnee_ohne_entschaedigung (tag : Datum) (h : tag.lt ab2023 = false) (e : Wertung) :
    wasserDuldung tag .wasserUndSchnee e = some .ohneEntschaedigung := by
  simp [wasserDuldung, seit, h]

example : pflanzung ⟨2026, 1, 1⟩ false false 400 = some .erlaubt ∧ pflanzung ⟨2026, 1, 1⟩ false false 399 = some .zustimmungFehlt ∧
    pflanzung ⟨2026, 1, 1⟩ false true 100 = some .erlaubtMitZustimmung ∧ pflanzung ⟨2026, 1, 1⟩ true false 0 = some .nichtErfasst ∧
    pflanzung ⟨2017, 3, 9⟩ false false 400 = none ∧ zustimmungZuErteilen ⟨2026, 1, 1⟩ .nein .nein .nein = some .ja ∧
    zustimmungZuErteilen ⟨2026, 1, 1⟩ .nein .ja .nein = some .nein := by decide
example : heckeUeberhangEingehalten ⟨2026, 1, 1⟩ false 100 false = some (some true) ∧ heckeUeberhangEingehalten ⟨2026, 1, 1⟩ false 101 false = some (some false) ∧
    heckeUeberhangEingehalten ⟨2026, 1, 1⟩ false 0 true = some (some false) ∧ heckeUeberhangEingehalten ⟨2026, 1, 1⟩ true 200 true = some none ∧
    entschaedigungRueckschnitt ⟨2026, 1, 1⟩ false .sichtOderSchnee true = some (some true) ∧
    entschaedigungRueckschnitt ⟨2026, 1, 1⟩ false .sichtOderSchnee false = some (some false) ∧
    entschaedigungRueckschnitt ⟨2026, 1, 1⟩ true .sichtOderSchnee true = some none ∧
    waldAuslichtenVerlangbar ⟨2026, 1, 1⟩ false 400 .ja = some .ja ∧ waldAuslichtenVerlangbar ⟨2026, 1, 1⟩ false 401 .ja = some .nein ∧
    waldAuslichtenVerlangbar ⟨2026, 1, 1⟩ true 100 .ja = some .nein := by decide
example : wasserDuldung ⟨2026, 1, 1⟩ .graeben .ja = some .gegenEntschaedigung ∧ wasserDuldung ⟨2026, 1, 1⟩ .graeben .nein = some .entschaedigungOffen ∧
    wasserDuldung ⟨2026, 1, 1⟩ .graeben .offen = some .entschaedigungOffen ∧ wasserDuldung ⟨2023, 6, 30⟩ .graeben .ja = none ∧
    fahrzeugBeistellen ⟨2026, 1, 1⟩ true true true .ja = some .ja ∧ fahrzeugBeistellen ⟨2026, 1, 1⟩ false true true .ja = some .nein ∧
    fahrzeugBeistellen ⟨2026, 1, 1⟩ true true false .ja = some .nein ∧
    fahrzeugBeistellen ⟨2026, 1, 1⟩ true true true .nein = some .nein ∧
    baustoffeBeistellen ⟨2026, 1, 1⟩ true true true .ja .ja = some .nein ∧
    baustoffeBeistellen ⟨2026, 1, 1⟩ true true true .ja .nein = some .ja ∧
    baustoffeBeistellen ⟨2026, 1, 1⟩ true true false .ja .nein = some .nein ∧
    baustoffeBeistellen ⟨2026, 1, 1⟩ true true true .nein .nein = some .nein ∧
    baustoffeBeistellen ⟨2026, 1, 1⟩ true true true .offen .nein = some .offen := by decide
example : hoechstsummeCent 10000000 = 4000000 ∧ beitragCent ⟨2026, 1, 1⟩ 4000000 500 2000 = some 1000000 ∧
    beitragCent ⟨2021, 12, 31⟩ 4000000 500 2000 = none ∧ beitragCent ⟨2026, 1, 1⟩ 4000000 2001 2000 = none ∧
    zeitlichFruehestensVorschreibbar ⟨2026, 1, 2⟩ (some ⟨2026, 1, 1⟩) = some true ∧ zeitlichFruehestensVorschreibbar ⟨2026, 1, 1⟩ none = some false ∧
    zuStunden ⟨2026, 1, 1⟩ true false true .nein = some .ja ∧ zuStunden ⟨2026, 1, 1⟩ true false false .ja = some .ja ∧
    zuStunden ⟨2026, 1, 1⟩ true false false .nein = some .nein ∧ zuStunden ⟨2026, 1, 1⟩ false false true .ja = some .nein ∧
    zuStunden ⟨2026, 1, 1⟩ true true true .ja = some .nein ∧ hoechstzinsenCent 1000000 1200000 = 200000 ∧ hoechstzinsenCent 1000000 900000 = 0 := by decide
example : verlaengerungNichtAusgeschlossen ⟨2026, 1, 1⟩ 5 true = some true ∧ verlaengerungNichtAusgeschlossen ⟨2026, 1, 1⟩ 6 true = some false ∧
    verlaengerungNichtAusgeschlossen ⟨2026, 1, 1⟩ 1 false = some false ∧ entschaedigungBausperre ⟨2026, 1, 1⟩ = some false := by decide
example : bausperreGilt ⟨2024, 5, 6⟩ ⟨2024, 5, 6⟩ 0 false ⟨2029, 5, 5⟩ = some .ja ∧
    bausperreGilt ⟨2024, 5, 6⟩ ⟨2024, 5, 6⟩ 0 false ⟨2029, 5, 6⟩ = some .offen ∧
    bausperreGilt ⟨2024, 5, 6⟩ ⟨2024, 5, 6⟩ 0 false ⟨2029, 5, 7⟩ = some .nein ∧
    bausperreGilt ⟨2024, 5, 6⟩ ⟨2024, 5, 20⟩ 0 false ⟨2029, 5, 5⟩ = some .ja ∧
    bausperreGilt ⟨2024, 5, 6⟩ ⟨2024, 5, 20⟩ 0 false ⟨2029, 5, 7⟩ = some .offen ∧
    bausperreGilt ⟨2024, 5, 6⟩ ⟨2024, 5, 20⟩ 0 false ⟨2029, 5, 21⟩ = some .nein ∧
    bausperreGilt ⟨2024, 5, 6⟩ ⟨2024, 5, 20⟩ 0 false ⟨2024, 5, 19⟩ = some .offen ∧
    bausperreGilt ⟨2024, 5, 6⟩ ⟨2024, 5, 5⟩ 0 false ⟨2025, 1, 1⟩ = none ∧
    bausperreGilt ⟨2024, 5, 6⟩ ⟨2024, 5, 6⟩ 5 false ⟨2029, 5, 7⟩ = some .ja ∧
    bausperreGilt ⟨2024, 5, 6⟩ ⟨2024, 5, 6⟩ 6 false ⟨2029, 5, 7⟩ = none ∧
    bausperreGilt ⟨2024, 5, 6⟩ ⟨2024, 5, 6⟩ 0 true ⟨2025, 1, 1⟩ = some .nein := by decide +kernel
example : ([500, 1500].map (fun f => hoechstsummeCent 10000000 * f / 2000)).sum ≤ 10000000 * 40 / 100 :=
  strassenbeitraege_hoechstens 10000000 2000 (by decide) [500, 1500] (by decide)
example : entschaedigungRueckschnitt ⟨2026, 4, 1⟩ false .ragtHinein true = some (some false) := ueberhang_ohne_entschaedigung _ (by decide) true
example : wasserDuldung ⟨2026, 4, 1⟩ .wasserUndSchnee .ja = some .ohneEntschaedigung := wasser_und_schnee_ohne_entschaedigung _ (by decide) .ja

-- §§ 45: vor dem 1. Juli 2023 keine Antwort. § 41: Verordnung von 2018; zwei Jahre Verlängerung, Kundmachung zwei Monate nach Erlassung.
example : fahrzeugBeistellen ⟨2018, 1, 1⟩ true true true .ja = none ∧
    baustoffeBeistellen ⟨2018, 1, 1⟩ true true true .ja .nein = none ∧
    bausperreGilt ⟨2018, 1, 1⟩ ⟨2018, 1, 1⟩ 0 false ⟨2019, 1, 1⟩ = some .ja ∧
    bausperreGilt ⟨2020, 1, 1⟩ ⟨2020, 3, 1⟩ 2 false ⟨2027, 2, 1⟩ = some .offen := by decide +kernel

end AustrianLawLean.KtnStrG.Pflichten
