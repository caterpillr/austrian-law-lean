import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Bgld. RPG 2019: Rechenzentren (§§ 22j und 22k)

LGBl. Nr. 87/2026, ausgegeben am 21. Dezember 2026, fügt die §§ 22j und 22k ein; sie gelten seit dem der Kundmachung folgenden Tag, dem
22. Dezember 2026 (§ 59 Abs 19). Fassung: RIS, Gesetzesnummer 20001224, abgefragt am 31. Dezember 2026. CC BY 4.0.

Zitate (wörtlich, Auszüge):
* **§ 22j Abs 1 (LBG40029841):** „sind nur auf Flächen zulässig, die von der Landesregierung durch Verordnung als geeignete Standorte für
  Rechenzentren festgelegt wurden. Die Standortfestlegung ist unabhängig von der elektrischen Bezugsleistung des Rechenzentrums
  erforderlich.“
* **§ 22j Abs 2 (LBG40029841):** „Die bloße gesellschaftsrechtliche oder organisatorische Zugehörigkeit zu einem Unternehmen oder
  Unternehmensverbund begründet für sich allein keinen solchen Zusammenhang.“
* **§ 22j Abs 3 (LBG40029841):** „Räumlich und funktionell zusammenhängende Rechenzentrumsanlagen sind für die Ermittlung dieser Leistung
  zusammenzurechnen;“
* **§ 22j Abs 10 (LBG40029841):** „eine entgegenstehende Festlegung des Flächenwidmungsplanes hindert die Rechenzentrumsnutzung nicht.“
  „Die Standortverordnung ersetzt keine sonstige gesetzlich erforderliche Bewilligung.“
* **§ 22k Abs 2 (LBG40029842):** „Eine dauernde Einstellung des Betriebs liegt insbesondere vor, wenn das Rechenzentrum länger als zwei
  Jahre nicht betrieben wird und die Wiederaufnahme oder eine zulässige Nachnutzung innerhalb angemessener Frist nicht glaubhaft gemacht
  wird. Zeiten einer nachweislich geplanten Modernisierung gelten nicht als dauernde Einstellung.“
* **§ 22k Abs 5 (LBG40029842):** „sowie danach in Abständen von längstens fünf Jahren nachzuweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Die Bestimmungen sind neu. Die Suche beim VwGH mit ‚Burgenland Rechenzentrum Raumplanung‘ (31. Dezember 2026) ergab keine Treffer.

## Geltungsbeginn

Seit 22. Dezember 2026. Vor diesem Tag kennt das Gesetz keine eigene Regel für Rechenzentren; das Modell antwortet `offen`
(Zulässigkeit nach dem Flächenwidmungsplan). Eine Übergangsregel für anhängige Bewilligungsverfahren enthält LGBl. Nr. 87/2026 nicht.

## Erste Standortverordnung

LGBl. Nr. 99/2026, ausgegeben am 23. Dezember 2026, ist die erste Verordnung nach § 22j (Rechenzentrum-Standortverordnung
Nickelsdorf, in Kraft seit 24. Dezember 2026, § 8; im RIS nur als Kundmachung, nicht als konsolidierter Text). Sie legt in der
Katastralgemeinde Nickelsdorf drei Teilflächen von zusammen rund 38,75 ha fest, *für eine maßgebliche elektrische Bezugsleistung
von insgesamt höchstens 500 MW* (§ 2 Abs 3). Sie gilt nur für die dort abgegrenzte Fläche, ersetzt keine sonstige Bewilligung
(§ 2 Abs 4) und stellt Auflagen, etwa: Bebauungsdichte höchstens 60 %, Höhe höchstens 25 m, geschlossene Kühlkreisläufe und für
Kühlzwecke höchstens 14 040 m³ Frischwasser je Kalenderjahr (im Jahr der ersten Befüllung gilt eine eigene Regel). Ob ein
Vorhaben auf der Fläche die Auflagen erfüllt, rechnet das Modell nicht.

## Befunde

* **Auch kleine Rechenzentren brauchen einen Standort (`klein_braucht_standort`):** Die Pflicht zur Standortverordnung gilt unabhängig
  von der Leistung; unter 10 MW entfällt sie nur, wenn die Anlage mit einem Betrieb anderen Hauptzwecks zusammenhängt und überwiegend
  ihm dient (Abs 2).
* **Teilen hilft nicht (`teile_zaehlen_zusammen`):** Die Leistungen zusammenhängender Anlagen werden addiert. Der Zusammenhang ist Voraussetzung der
  Eingabeliste; der Satz zeigt nur die Addition.
* **Ab 10 MW geht die Verordnung dem Flächenwidmungsplan vor (`widerspruch_hindert_nur_klein`).**

**Annahmen:** Leistungen in Kilowatt (10 MW = 10 000 kW). Ob Anlagen „räumlich und funktionell zusammenhängen“, ob ein Zusammenhang
mit einem anderen Betrieb besteht und ob etwas „wesentlich“ ist, sind Eingaben.

## Nicht modelliert

* Die Rechenzentrum-Standortverordnung Nickelsdorf (LGBl. Nr. 99/2026): Abgrenzung der Fläche (Anlage 1), Höchstleistung,
  Bebauung, Begrünung, ökologische Ausgleichsflächen, Kühlung und Wasser, weitere Auflagen (§§ 1 bis 7). `standortFestlegbar`
  und `widmungHindertNicht` nehmen die Festlegung als Eingabe.
* § 22j Abs 5 (Abwägungskriterien), Abs 6 (Grundlagenforschung), Abs 7 (Umsetzungskriterien), Abs 8 und 9 (Umweltprüfung,
  Stellungnahmen), Abs 12 (Änderung der Verordnung).
* § 22k Abs 1 (Inhalt der Nachnutzungs- und Rückbaupflicht), Abs 3 Satz 2 und 3 (Inhalt des Konzepts), Abs 4 Satz 2, Abs 6 (neue
  Erklärung), Abs 7 (Rechtsnachfolge, Anzeige, Behörde).
* § 2a Abs 1 Z 8 (Begriff des Rechenzentrums) und die übrigen Änderungen des LGBl. Nr. 87/2026 (§ 40 Abs 5, § 48 Abs 5, § 57, § 59 Abs 18).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22j Abs 1 bis 4, 10 und 11, 22k Abs 2 bis 5 Bgld. RPG 2019 (Rechenzentren) | `klein_braucht_standort`, `teile_zaehlen_zusammen`, `widerspruch_hindert_nur_klein`

namespace AustrianLawLean.BgldRPG.Rechenzentren

open Grundlagen.Wertung Grundlagen.Wertung.Wertung
open Grundlagen

/-- § 59 Abs 19: seit 22. Dezember 2026. -/
def inkraft : Datum := ⟨2026, 12, 22⟩

/-- Liegt der Stichtag vor dem Inkrafttreten? -/
def vorher (stichtag : Datum) : Bool := Datum.lt stichtag inkraft

/-- § 22j Abs 3: Maßgebliche elektrische Bezugsleistung in kW, alle zusammenhängenden Anlagen und absehbaren Ausbaustufen addiert. -/
def bezugsleistung (teile : List Nat) : Nat := teile.sum

/-- Die Schwelle des § 22j: mindestens 10 MW. -/
def gross (kw : Nat) : Bool := decide (10000 ≤ kw)

example : gross 9999 = false ∧ gross 10000 = true ∧ gross (bezugsleistung [6000, 4000]) = true := by decide

/-- **Satz (Zusammenrechnen):** Zwei zusammenhängende Teile, von denen keiner allein 10 MW erreicht, können es gemeinsam. -/
theorem teile_zaehlen_zusammen : gross 6000 = false ∧ gross 4000 = false ∧ gross (bezugsleistung [6000, 4000]) = true := by decide

/-- § 22j Abs 2: Die Anlage zur Datenverarbeitung ist ausgenommen, wenn sie unter 10 MW hat, in unmittelbarem räumlichem und funktionellem
    Zusammenhang mit einem Betrieb oder einer Einrichtung mit anderem Hauptzweck steht (`zusammenhang`; bloße Konzernzugehörigkeit
    genügt nicht) und überwiegend dessen Aufgaben dient (`dient`). -/
def ausgenommen (kw : Nat) (zusammenhang dient : Wertung) : Wertung :=
  und (ofBool (!gross kw)) (und zusammenhang dient)

/-- § 22j Abs 1 und 2: Ist eine Standortverordnung erforderlich? `vorhaben`: Errichtung, wesentliche Erweiterung oder wesentliche Änderung
    der Nutzung; der unveränderte Bestand ist nicht erfasst. -/
def standortErforderlich (tag : Datum) (vorhaben : Wertung) (kw : Nat) (zusammenhang dient : Wertung) : Wertung :=
  if vorher tag then offen else und vorhaben (nicht (ausgenommen kw zusammenhang dient))

/-- **Satz (auch klein):** Ohne Zusammenhang mit einem anderen Betrieb braucht jede Errichtung eines Rechenzentrums einen festgelegten
    Standort, wie klein es auch ist. -/
theorem klein_braucht_standort (tag : Datum) (ht : vorher tag = false) (kw : Nat) (d : Wertung) :
    standortErforderlich tag ja kw nein d = ja := by
  unfold standortErforderlich ausgenommen; rw [ht]
  cases gross kw <;> cases d <;> rfl

example : standortErforderlich ⟨2026, 12, 22⟩ ja 1 nein nein = ja ∧ standortErforderlich ⟨2026, 12, 22⟩ ja 9999 ja ja = nein ∧
    standortErforderlich ⟨2026, 12, 22⟩ ja 10000 ja ja = ja ∧ standortErforderlich ⟨2026, 12, 22⟩ nein 10000 nein nein = nein ∧
    standortErforderlich ⟨2026, 12, 21⟩ ja 10000 nein nein = offen := by decide

/-- § 22j Abs 1 und 10: Stehen Standortpflicht und Flächenwidmungsplan nicht entgegen? Auf einem festgelegten Standort ist ab 10 MW die
    Standortverordnung selbst die Widmung, unter 10 MW bleibt der Plan maßgeblich (`planErlaubt`). Ohne Festlegung geht es nur, wenn keine
    Standortverordnung erforderlich ist; dann entscheidet der Plan. -/
def widmungHindertNicht (tag : Datum) (kw : Nat) (festgelegt : Bool) (erforderlich planErlaubt : Wertung) : Wertung :=
  if vorher tag then offen else
  oder (und (ofBool festgelegt) (if gross kw then ja else planErlaubt))
    (und (nicht erforderlich) planErlaubt)

/-- **Satz (Vorrang erst ab 10 MW):** Widerspricht der Plan, hindert er die Nutzung auf einem festgelegten Standort nur unter 10 MW. -/
theorem widerspruch_hindert_nur_klein (tag : Datum) (ht : vorher tag = false) (kw : Nat) :
    widmungHindertNicht tag kw true ja nein = ofBool (gross kw) := by
  unfold widmungHindertNicht; rw [ht]
  cases gross kw <;> rfl

example : widmungHindertNicht ⟨2027, 1, 1⟩ 10000 true ja nein = ja ∧ widmungHindertNicht ⟨2027, 1, 1⟩ 9999 true ja nein = nein ∧
    widmungHindertNicht ⟨2027, 1, 1⟩ 9999 false ja ja = nein ∧ widmungHindertNicht ⟨2027, 1, 1⟩ 200 false nein ja = ja ∧
    widmungHindertNicht ⟨2027, 1, 1⟩ 20000 false nein ja = ja := by decide

/-- § 22j Abs 4 Z 1 bis 8: Voraussetzungen der Standortfestlegung; Z 6 (unterbrechungsfreie Stromversorgung ohne Verbrennungsaggregate) nur
    ab 10 MW. Die Landesregierung „kann“ dann festlegen: sind alle erfüllt, bleibt es `offen`. -/
def standortFestlegbar (tag : Datum) (kw : Nat) (eignung stromVersorgung energiekonzept erschliessung kuehlkonzept speicherkonzept
    netzkostenUnbedenklich keinUeberwiegendesInteresse : Wertung) : Wertung :=
  if vorher tag then offen else
  [eignung, stromVersorgung, energiekonzept, erschliessung, kuehlkonzept, (if gross kw then speicherkonzept else ja),
    netzkostenUnbedenklich, keinUeberwiegendesInteresse].foldr und offen

example : standortFestlegbar ⟨2027, 1, 1⟩ 9999 ja ja ja ja ja nein ja ja = offen ∧
    standortFestlegbar ⟨2027, 1, 1⟩ 10000 ja ja ja ja ja nein ja ja = nein ∧
    standortFestlegbar ⟨2027, 1, 1⟩ 9999 ja ja nein ja ja ja ja ja = nein := by decide

/-- § 22j Abs 11 Satz 1: Ist die landesrechtliche Bewilligung gesperrt? Ist eine Standortverordnung erforderlich, darf sie nur erteilt werden, wenn die
    Übereinstimmung mit ihr und den Umsetzungskriterien nachgewiesen ist; das ist notwendig, nicht hinreichend. -/
def bewilligungGesperrt (tag : Datum) (erforderlich nachgewiesen : Wertung) : Wertung :=
  if vorher tag then offen else und erforderlich (nicht nachgewiesen)

example : bewilligungGesperrt ⟨2027, 1, 1⟩ ja nein = ja ∧ bewilligungGesperrt ⟨2027, 1, 1⟩ ja ja = nein ∧
    bewilligungGesperrt ⟨2027, 1, 1⟩ nein nein = nein := by decide

/-! ## Nachnutzung, Rückbau und Sicherstellung (§ 22k) -/

/-- § 22k Abs 2: Liegt eine dauernde Einstellung vor? Länger als zwei Jahre nicht betrieben, Wiederaufnahme oder Nachnutzung nicht
    glaubhaft, keine geplante Modernisierung. Bis zu zwei Jahren sagt der Satz nichts („insbesondere“): `offen`. -/
def dauerndEingestellt (tag letzterBetrieb : Datum) (glaubhaft modernisierung : Wertung) : Wertung :=
  if vorher tag then offen
  else und (nicht modernisierung) (if Datum.lt (Datum.plusJahre letzterBetrieb 2) tag then oder (nicht glaubhaft) offen else offen)

/-- Grenze: Am zweiten Jahrestag ist die Frist noch nicht überschritten, am Tag danach schon. -/
example : dauerndEingestellt ⟨2029, 3, 1⟩ ⟨2027, 3, 1⟩ nein nein = offen ∧
    dauerndEingestellt ⟨2029, 3, 2⟩ ⟨2027, 3, 1⟩ nein nein = ja ∧ dauerndEingestellt ⟨2029, 3, 2⟩ ⟨2027, 3, 1⟩ ja nein = offen ∧
    dauerndEingestellt ⟨2029, 3, 2⟩ ⟨2027, 3, 1⟩ nein ja = nein := by decide

/-- § 22k Abs 3 Satz 1 und Abs 4: Sind vor Beginn der Errichtung Rückbaukonzept und Einstandserklärung vorzulegen? Ab 10 MW. -/
def sicherstellungVorBaubeginn (tag : Datum) (kw : Nat) : Wertung := if vorher tag then offen else ofBool (gross kw)

example : sicherstellungVorBaubeginn ⟨2027, 1, 1⟩ 10000 = ja ∧ sicherstellungVorBaubeginn ⟨2027, 1, 1⟩ 9999 = nein := by decide

/-- § 22k Abs 5 Satz 3: Spätester Tag für den nächsten Nachweis der Leistungsfähigkeit: fünf Jahre nach dem letzten. -/
def naechsterNachweisBis (letzter : Datum) : Datum := Datum.plusJahre letzter 5

example : naechsterNachweisBis ⟨2027, 3, 1⟩ = ⟨2032, 3, 1⟩ ∧ naechsterNachweisBis ⟨2028, 2, 29⟩ = ⟨2033, 2, 28⟩ := by decide

end AustrianLawLean.BgldRPG.Rechenzentren
