import AustrianLawLean.StrassentunnelSG.Geltung

/-!
# Straßentunnel-Sicherheitsgesetz: Videoüberwachung (§ 4 Abs 5)

Fassung: RIS, § 4 des Straßentunnel-Sicherheitsgesetzes (Gesetzesnummer 20004722), `NOR40125576`, in Kraft seit
31. Dezember 2010; geltende Fassung am 30. Dezember 2026, CC BY 4.0.

Zitate:
* **Z 4:** „Aufzeichnung und Wiedergabe der Bilder haben in einer Qualität zu erfolgen, die eine Erkennbarkeit einzelner
  Personen oder Fahrzeugkennzeichen ausschließt.“
* **Z 6:** „Die Bilder sind spätestens nach Ablauf von 72 Stunden, gerechnet vom Zeitpunkt der erstmaligen Aufzeichnung,
  zu löschen.“
* **Z 7:** „Werden mit dem Videoüberwachungssystem Bilder von erheblichen Störungen oder Unfällen (Abs. 7)
  aufgezeichnet, so dürfen diese Aufzeichnungen, soweit dies für die Erfüllung der in Z 2 genannten Zwecke erforderlich
  ist, abweichend von Z 4 auch in einer Qualität erfolgen, welche die Erkennbarkeit einzelner Personen oder
  Fahrzeugkennzeichen zulässt.“ … „längstens jedoch bis zum Ablauf von drei Jahren, gerechnet vom Zeitpunkt der
  erstmaligen Aufzeichnung.“
* **Z 8:** Kurze Bildfolgen dürfen an Medien übermittelt werden, „soweit eine Identifizierung von Personen oder
  Fahrzeugen nicht möglich ist.“

Lesarten:
* **72 Stunden:** Die Zeiten sind Stunden seit der erstmaligen Aufzeichnung. Die Frist läuft ununterbrochen (Stunden
  kennen weder Wochenende noch Feiertag; § 902 ABGB regelt nur Fristen nach Tagen, Wochen, Monaten und Jahren, und § 903
  verschiebt nur einen letzten Tag). Ein Bild, das genau
  72 Stunden alt ist, muss noch nicht gelöscht sein, aber nach 72 Stunden schon.
* **Erforderlichkeit (Z 7):** Ob eine längere Aufbewahrung oder die bessere Qualität „erforderlich“ ist, ist eine
  Wertung. Ein `ja` sagt nur, dass § 4 Abs 5 nicht entgegensteht, nicht, dass keine andere Vorschrift (Datenschutz)
  entgegensteht.
* **Drei Jahre:** Der letzte Tag ist der Jahrestag der erstmaligen Aufzeichnung (§ 902 Abs 2 ABGB, Lesart); am Tag nach
  dem Jahrestag ist die Höchstdauer überschritten. Ein Höchstmaß wird nicht wegen Wochenende oder Feiertag verlängert
  (bloßer Zeitablauf, an dem keine Handlung hängt; Gegenlesart: die Löschung dürfte am nächsten Werktag geschehen).
* **Vor dem 31. Dezember 2010** liefern die Funktionen ‚nicht modelliert‘.

**Annahme:** Der Tunnel fällt unter das Gesetz (§ 1, mehr als 500 m, Bundesstraße A oder S; siehe
`AustrianLawLean.StrassentunnelSG.Geltung`) und wird von einer Überwachungszentrale überwacht (§ 4 Abs 5). Die Funktionen prüfen das nicht.

## Geltungsbeginn

Das Modell folgt `NOR40125576` (seit 31. Dezember 2010). Die frühere Fassung `NOR40077255` (9. Mai 2006 bis
30. Dezember 2010) verlangte in Z 6 die Löschung schon nach vier statt 72 Stunden; sie ist nicht modelliert. Für
frühere Stichtage und für Aufzeichnungen aus dieser Zeit sagen die Funktionen ‚nicht modelliert‘.

## Rechtsprechung

Siehe das Modul `AustrianLawLean.StrassentunnelSG.Geltung`: Die Treffer der Wortabfrage sagen nichts zu den hier
modellierten Paragraphen. Die Abfrage nach der Norm (§ 4) beim VwGH ergab keine Treffer, für §§ 7a und 10 ist sie nicht
gelungen. Dieses Modul zitiert keinen Rechtssatz.

## Befunde

* `loeschpflicht_73`: Ein gewöhnliches Bild ist nach mehr als 72 Stunden zu löschen; bei genau 72 Stunden noch nicht
  (`loeschpflicht_72`).
* `aufzeichnung_ereignis_drei_jahre`: Aufzeichnungen erheblicher Störungen dürfen längstens drei Jahre bleiben, auch
  wenn die Aufbewahrung weiterhin erforderlich wäre (`ereignis_nie_nach_drei_jahren`).
* `medien_nie_identifizierend`: An Medien darf keine Bildfolge gehen, die Personen oder Fahrzeuge erkennen lässt.

## Nicht modelliert

* Z 1 (Kenntlichmachung durch „geeignete Maßnahmen“), Z 2 (Zweckbindung), Z 3 (technische Ausgestaltung), Z 5 (Schutz
  vor Zugriff Unbefugter): Wertungen ohne Rechenwert.
* Die Pflicht, die Erkennbarkeit „zum frühestmöglichen Zeitpunkt“ wieder auszuschließen (Z 7 letzter Satz): Zeitpunkt
  unbestimmt.
* Z 7: die Zwecke der längeren Aufbewahrung (Feststellung rechtserheblicher Tatsachen, Analyse der Technik) stehen nur
  in der Wertung ‚erforderlich‘.
* Z 8: dass es „kurze Bildfolgen“ sind und der Zweck „Information der Öffentlichkeit“.
* Datenschutzrecht (DSGVO, DSG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 5 Z 4, 6, 7 und 8 StSG: Löschen nach 72 Stunden, Unfallaufnahmen bis drei Jahre, Medien | `loeschpflicht_73`, `ereignis_nie_nach_drei_jahren`

namespace AustrianLawLean.StrassentunnelSG.Video

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StrassentunnelSG.Geltung (fassungModelliert)

/-- Art der Aufzeichnung. -/
inductive Aufnahme where
  /-- Gewöhnliches Bild. -/
  | gewoehnlich
  /-- Aufzeichnung einer erheblichen Störung oder eines Unfalls (§ 4 Abs 7). -/
  | stoerungOderUnfall
  deriving DecidableEq, Repr

/-- Die Pflicht zur Löschung zu einem Zeitpunkt. -/
inductive Loeschstand where
  /-- § 4 Abs 5 verlangt jetzt die Löschung. -/
  | zuLoeschen
  /-- Aufbewahrung steht nach § 4 Abs 5 nicht entgegen. -/
  | darfBleiben
  /-- Hängt an der Erforderlichkeit. -/
  | offen
  /-- Stichtag vor der modellierten Fassung. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Alter einer Aufnahme: angefangene Stunden seit der erstmaligen Aufzeichnung (72 Stunden und 30 Minuten sind 73), Tag der erstmaligen Aufzeichnung und heute. -/
structure Alter where
  stunden : Nat
  erstmals : Datum
  heute : Datum

/-- § 4 Abs 5 Z 6 und 7: Höchstdauer. Ein Bild, das nicht eine Störung oder einen Unfall zeigt, ist nach mehr als
72 Stunden zu löschen. Eine Aufzeichnung von Störung oder Unfall darf darüber hinaus bleiben, solange „unbedingt
erforderlich“, längstens drei Jahre.
@key 20004722/p4/abs5/z6
@key 20004722/p4/abs5/z7 -/
def loeschstand (art : Aufnahme) (a : Alter) (erforderlich : Wertung) : Loeschstand :=
  if fassungModelliert a.heute && fassungModelliert a.erstmals then
    if a.stunden ≤ 72 then .darfBleiben
    else match art with
      | .gewoehnlich => .zuLoeschen
      | .stoerungOderUnfall =>
        if Datum.lt (a.erstmals.plusJahre 3) a.heute then .zuLoeschen
        else match erforderlich with
          | .ja => .darfBleiben
          | .nein => .zuLoeschen
          | .offen => .offen
  else
    .nichtModelliert

/-- § 4 Abs 5 Z 4 und 7: Dürfen Personen oder Kennzeichen erkennbar sein? Nur bei Störung oder Unfall und soweit für
die Zwecke der Z 2 erforderlich.
@key 20004722/p4/abs5/z4 -/
def erkennbarkeitZulaessig (stichtag : Datum) (art : Aufnahme) (erforderlich : Wertung) : Option Wertung :=
  if fassungModelliert stichtag then
    some (match art with
      | .gewoehnlich => .nein
      | .stoerungOderUnfall => erforderlich)
  else
    none

/-- § 4 Abs 5 Z 8: Übermittlung kurzer Bildfolgen an Medien „im Bedarfsfall auf Anfrage manuell“, soweit keine
Identifizierung möglich ist. `ja` heißt nur, dass Z 8 nicht entgegensteht.
@key 20004722/p4/abs5/z8 -/
def medienuebermittlung (stichtag : Datum) (identifizierbar : Bool) (anfrage manuell : Bool)
    (bedarf : Wertung) : Option Wertung :=
  if fassungModelliert stichtag then
    some (if identifizierbar || !anfrage || !manuell then .nein else bedarf)
  else
    none

/-! ## Sätze und Beispiele -/

private def erst : Datum := ⟨2026, 3, 10⟩

/-- Ein gewöhnliches Bild muss bei genau 72 Stunden noch nicht gelöscht sein. -/
theorem loeschpflicht_72 (e : Wertung) :
    loeschstand .gewoehnlich ⟨72, erst, ⟨2026, 3, 13⟩⟩ e = .darfBleiben := by
  cases e <;> decide

/-- Nach 73 Stunden muss es gelöscht sein. -/
theorem loeschpflicht_73 (e : Wertung) :
    loeschstand .gewoehnlich ⟨73, erst, ⟨2026, 3, 13⟩⟩ e = .zuLoeschen := by
  cases e <;> decide

/-- Allgemein: Ein gewöhnliches Bild, das älter als 72 Stunden ist, ist zu löschen (in der modellierten Fassung). -/
theorem gewoehnlich_nach_72 (a : Alter) (e : Wertung) (h : 72 < a.stunden)
    (h1 : fassungModelliert a.heute = true) (h2 : fassungModelliert a.erstmals = true) :
    loeschstand .gewoehnlich a e = .zuLoeschen := by
  have : ¬ a.stunden ≤ 72 := by omega
  simp [loeschstand, h1, h2, this]

example : loeschstand .gewoehnlich ⟨200, erst, ⟨2026, 3, 19⟩⟩ .ja = .zuLoeschen :=
  gewoehnlich_nach_72 _ _ (by decide) (by decide) (by decide)

/-- Unfallaufnahme: am dritten Jahrestag darf sie noch bleiben, wenn erforderlich. -/
theorem aufzeichnung_ereignis_drei_jahre :
    loeschstand .stoerungOderUnfall ⟨26304, erst, ⟨2029, 3, 10⟩⟩ .ja = .darfBleiben := by decide

/-- Am Tag danach nicht mehr. -/
theorem aufzeichnung_ereignis_tag_danach :
    loeschstand .stoerungOderUnfall ⟨26328, erst, ⟨2029, 3, 11⟩⟩ .ja = .zuLoeschen := by decide

/-- Nach Ablauf der drei Jahre hilft auch keine Erforderlichkeit mehr. -/
theorem ereignis_nie_nach_drei_jahren (a : Alter) (e : Wertung) (h : 72 < a.stunden)
    (h1 : fassungModelliert a.heute = true) (h2 : fassungModelliert a.erstmals = true)
    (h3 : Datum.lt (a.erstmals.plusJahre 3) a.heute = true) :
    loeschstand .stoerungOderUnfall a e = .zuLoeschen := by
  have : ¬ a.stunden ≤ 72 := by omega
  simp [loeschstand, h1, h2, this, h3]

example : loeschstand .stoerungOderUnfall ⟨40000, erst, ⟨2030, 10, 1⟩⟩ .ja = .zuLoeschen :=
  ereignis_nie_nach_drei_jahren _ _ (by decide) (by decide) (by decide) (by decide)

/-- Ohne Antwort zur Erforderlichkeit bleibt es offen. -/
theorem ereignis_offen : loeschstand .stoerungOderUnfall ⟨100, erst, ⟨2026, 3, 15⟩⟩ .offen = .offen := by decide

/-- Ist die Aufbewahrung nicht erforderlich, ist zu löschen. -/
theorem ereignis_nicht_erforderlich :
    loeschstand .stoerungOderUnfall ⟨100, erst, ⟨2026, 3, 15⟩⟩ .nein = .zuLoeschen := by decide

/-- Eine Aufzeichnung von vor dem 31. Dezember 2010 ist nicht modelliert. -/
theorem vor_2010_video :
    loeschstand .gewoehnlich ⟨100, ⟨2010, 12, 30⟩, ⟨2011, 1, 3⟩⟩ .ja = .nichtModelliert := by decide

/-- Am Stichtag 30. Dezember 2026: Kennzeichen erkennbar ist bei gewöhnlichen Bildern nicht zulässig. -/
theorem gewoehnlich_nie_erkennbar (e : Wertung) :
    erkennbarkeitZulaessig ⟨2026, 12, 30⟩ .gewoehnlich e = some .nein := by
  cases e <;> decide

/-- Bei Störung oder Unfall entscheidet die Erforderlichkeit. -/
theorem unfall_erkennbar : erkennbarkeitZulaessig ⟨2026, 12, 30⟩ .stoerungOderUnfall .ja = some .ja := by decide

/-- Am Stichtag 30. Dezember 2026: keine Bildfolge an Medien, die eine Person oder ein Kennzeichen erkennen lässt. -/
theorem medien_nie_identifizierend (anfrage manuell : Bool) (b : Wertung) :
    medienuebermittlung ⟨2026, 12, 30⟩ true anfrage manuell b = some .nein := by
  cases anfrage <;> cases manuell <;> cases b <;> decide

/-- Anonyme Bildfolgen auf Anfrage, manuell, bei Bedarf: Z 8 steht nicht entgegen. -/
theorem medien_anonym : medienuebermittlung ⟨2026, 12, 30⟩ false true true .ja = some .ja := by decide

/-- Ohne Anfrage keine Übermittlung. -/
theorem medien_ohne_anfrage : medienuebermittlung ⟨2026, 12, 30⟩ false false true .ja = some .nein := by decide

/-- Automatisierte Übermittlung ist nicht gedeckt. -/
theorem medien_nicht_manuell : medienuebermittlung ⟨2026, 12, 30⟩ false true false .ja = some .nein := by decide

end AustrianLawLean.StrassentunnelSG.Video
