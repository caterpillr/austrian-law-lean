import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Prostitutionsgesetz (Querschnitt: Alter, Orte, Umkreis, Anzeige, Strafrahmen)

Fassung: RIS, NÖ Prostitutionsgesetz, LGBl. 4005-3, zuletzt geändert durch LGBl. Nr. 27/2021 (in Kraft seit
14. April 2021), abgefragt am 15. Dezember 2026. Gesetzesnummer 20000520, Dokumentnummern
der zitierten Bestimmungen: § 3 LNO40055595, § 4 LNO40055596, § 6 LNO40055598.

§ 3 Abs 1 NÖ ProstG: „Personen – die das 18. Lebensjahr noch nicht vollendet haben, – bei denen dagegen
pflegschaftsbehördliche Bedenken bestehen, dürfen die Prostitution weder anbahnen noch ausüben.“

§ 3 Abs 2 Z 2 NÖ ProstG (Auszug): „Die Prostitution darf weder angebahnt noch ausgeübt werden […] 2. in –
Gebäuden, die religiösen Zwecken gewidmet sind, – Amtsgebäuden, – Schulen, […] – einem Umkreis von 250 m
Luftlinie zu all diesen Einrichtungen“.

§ 3 Abs 2 Z 3 NÖ ProstG: „in unmittelbarer Nähe zu sonstigen Haltestellen öffentlicher Verkehrsmittel“.

§ 3 Abs 2 Z 4 NÖ ProstG (Auszug): „in Gebäuden mit Wohnungen, die nicht zur Ausübung der Prostitution benützt
werden, oder die mit solchen Gebäuden einen gemeinsamen Zugang haben. Von diesem Verbot ausgenommen sind die
Wohnungen jener Personen, die die Dienste von Prostituierten ausschließlich für sich in Anspruch nehmen
(Hausbesuche)“.

§ 4 NÖ ProstG: Verfügungsberechtigte müssen die Prostitution „vorher der Gemeinde schriftlich anzeigen“.

§ 6 Abs 1 NÖ ProstG (Auszug): „mit einer Geldstrafe bis € 3.600,– und im Fall der Uneinbringlichkeit mit einer
Ersatzfreiheitsstrafe bis zu 3 Wochen, im Falle der Wiederholung mit einer Geldstrafe bis € 7.200,– und im Fall
der Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu 6 Wochen“.

§ 6 Abs 2 NÖ ProstG: „Keine Verwaltungsübertretung liegt vor, wenn die jeweilige Tathandlung (Unterlassung) zugleich
den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* Abgefragt: `ris.py judikatur` mit den Suchworten „Prostitution“ (VfGH, VwGH, LVwG) und „Bordellbewilligung“
  (VwGH, LVwG). Die Ergebnisse zu Niederösterreich betreffen Gewerbe- und Güterbeförderungsrecht; kein
  Rechtssatz zu § 3, § 4 oder § 6 NÖ ProstG.

## Befunde

* **Die Altersgrenze ist im Wortlaut das 18. Lebensjahr (§ 3 Abs 1)** wie in der Steiermark; das Modell zählt
  vollendete Lebensjahre und prüft die Grenze an 17 und 18 (`verbot_grenze_18`).
* **Der Umkreis ist 250 Meter Luftlinie** (§ 3 Abs 2 Z 2) und damit kürzer als die 300 Meter in Kärnten.
  Die Listen unterscheiden sich: NÖ nennt Bahnhöfe, Kuranstalten und Jugendtreffs, Kärnten Kindergärten,
  Sanatorien sowie Alten- und Erholungsheime. Wohnungsprostitution ist in Niederösterreich über Z 4 geregelt.
  Das Modell erfasst nur die Entfernung, nicht die Liste (`umkreis_grenze`); ohne Angabe der Entfernung ist das Ergebnis `offen`.
* **Die Anzeige ist „vorher“ zu erstatten (§ 4), ohne Frist in Tagen.** Anders als bei den Meldungen in Wien (§ 5 Abs 3 WPG 2011:
  Änderungen binnen einer Woche) oder in Kärnten (§ 8 Abs 2 lit d Z 1 K-PRG: Namen einen Tag vor der Ausübung) nennt § 4 keine Zahl von
  Tagen; das Modell rechnet deshalb keine Anzeigefrist. Die Pflichten sind verschieden (in NÖ die Anzeige des Lokals durch die
  Verfügungsberechtigten).
* **Die Ausnahme für Hausbesuche (Z 4) hebt nur das Verbot der Z 4 auf** (`ausnahme_nur_z4`, für jeden Ort, nicht nur im
  Beispiel): Das Ergebnis hängt von `hausbesuch` nur über das Verbot der Z 4 ab; die Verbote der Z 1, 2, 3, 5 und 6 bleiben
  im Modell unberührt.
* **Der Wiederholungszuschlag verdoppelt die Höchststrafe genau (3.600 auf 7.200 Euro)**, wie bei der
  Wiener Meldepflicht des § 17 Abs 4 (die Beträge stehen so im Text; `strafe_verdoppelt` entfaltet nur die Definition).

**Annahme (Altlokale, § 10 Abs 3):** Für Prostitutionslokale, die beim Inkrafttreten der Fassung LGBl. Nr. 27/2021 (14. April 2021)
nach § 4 ordnungsgemäß angezeigt waren, gelten nach § 10 Abs 3 der Umkreis von 250 m (Z 2 letzter Spiegelstrich) und Z 3 nicht. Das
Modell nimmt an, dass der Ort nicht in einem solchen Lokal liegt; für Altlokale geben `Ort.verbotZ2`, `umkreisAusreichend` und
`Ort.keinVerbotModelliert` beim Abstand und bei der Haltestelle ein Ergebnis, das das Gesetz dort nicht trifft.

## Nicht modelliert

* § 3 Abs 2 Z 1 (aufdringliche Weise, aufdringliche Kennzeichnung), Z 3 (unmittelbare Nähe zu Haltestellen) und Z 5 (Wohnungen, die auch
  von Kindern oder Jugendlichen bewohnt werden) sind unbestimmte Begriffe und kommen als Wertung in die Rechnung (`Ort.aufdringlich`,
  `Ort.haltestelleNah`, `Ort.kinderImWohnbereich`); das Modell entscheidet sie nicht. Z 6 (Orte und Zeiten nach einer Verordnung der Gemeinde nach
  § 5 Abs 1) ist eine Tatsache. Wer als Jugendlicher gilt, ist nicht gelöst.
* § 1 (Geltungsbereich) und § 2 (Begriffe Prostitution, Anbahnung, Gewerbsmäßigkeit, Prostitutionslokal): das Modell setzt voraus,
  dass Prostitution im Sinn des § 2 vorliegt.
* § 5 (Verordnungen der Gemeinde, Mitteilung der Anzeigen, eigener Wirkungsbereich), § 7 (Mitwirkung der Sicherheitsorgane), § 8 (Datenverwendung)
  und § 9 (Überwachung, Zutritt, Auskunft, Beweismittel) außer den Strafen.
* § 10 Abs 1 und 2 (Inkrafttreten 1984, Verordnungen) und Abs 3 (Altlokale; siehe die Annahme unter `## Befunde`).
* § 6 Abs 2 („Keine Verwaltungsübertretung liegt vor, wenn die jeweilige Tathandlung (Unterlassung) zugleich den Tatbestand einer in
  die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“, `LNO40055598`): Der Strafrahmen des Abs 1 gilt also nur, wenn keine
  gerichtlich strafbare Handlung vorliegt; das Modell prüft das nicht (`hoechststrafe` gilt unter dieser Annahme). § 6 Abs 1 Z 1 bis 7 im Einzelnen:
  Die Höchststrafe ist für alle Tatbestände gleich; der Tatbestand selbst wird nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 6 NÖ ProstG | `verbot_grenze_18`, `umkreis_grenze`, `ausnahme_nur_z4`

namespace AustrianLawLean.NOeProstG

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 3 Abs 1 NÖ ProstG: das 18. Lebensjahr noch nicht vollendet (vollendete Lebensjahre als Eingabe). -/
def unter18 (vollendeteJahre : Nat) : Bool := decide (vollendeteJahre < 18)

/-- § 3 Abs 1 NÖ ProstG: Anbahnung und Ausübung verboten bei unter 18 oder pflegschaftsbehördlichen Bedenken
(Tatsache ohne Voreinstellung). -/
def verboten (vollendeteJahre : Nat) (pflegschaftsBedenken : Bool) : Bool :=
  unter18 vollendeteJahre || pflegschaftsBedenken

theorem verbot_grenze_18 :
    verboten 17 false = true ∧ verboten 18 false = false := by decide

/-- Nicht-Leerheit: pflegschaftsbehördliche Bedenken genügen auch bei Volljährigen. -/
example : verboten 25 true = true := by decide

/-- § 3 Abs 2 Z 2 NÖ ProstG: im Umkreis von 250 m Luftlinie zu den genannten Einrichtungen. Eingabe: Luftlinie in
Metern zur nächsten genannten Einrichtung (`none`: nicht angegeben). Die Einrichtung liegt im Umkreis, wenn sie höchstens 250 m entfernt
ist (Lesart des Wortes „Umkreis“). `ja`: der Abstand reicht; ohne Angabe `offen`. -/
def umkreisAusreichend (meterLuftlinie : Option Nat) : Wertung :=
  match meterLuftlinie with
  | none => .offen
  | some m => Wertung.ofBool (decide (250 < m))

theorem umkreis_grenze :
    umkreisAusreichend (some 250) = .nein ∧ umkreisAusreichend (some 251) = .ja ∧ umkreisAusreichend none = .offen := by decide

/-- Ort der Ausübung oder Anbahnung nach § 3 Abs 2 NÖ ProstG, soweit modelliert. Unbestimmte Begriffe sind Wertungen (Voreinstellung:
keine, die Eingabe nennt sie), Tatsachen sind `Bool` oder `Option`. -/
structure Ort where
  /-- Z 1: aufdringliche Weise oder aufdringliche Kennzeichnung (Wertung). -/
  aufdringlich : Wertung
  /-- Z 2: Luftlinie in Metern zur nächsten genannten Einrichtung (`none`: nicht angegeben). -/
  meterZurEinrichtung : Option Nat
  /-- Z 3: unmittelbare Nähe zu einer Haltestelle öffentlicher Verkehrsmittel (Wertung). -/
  haltestelleNah : Wertung
  /-- Z 4: Gebäude mit Wohnungen, die nicht zur Prostitution genutzt werden, oder gemeinsamer Zugang. -/
  fremdeWohnungenImGebaeude : Bool
  /-- Z 4 Ausnahme: Wohnung jener Person, die die Dienste ausschließlich für sich in Anspruch nimmt (Hausbesuch). -/
  hausbesuch : Bool
  /-- Z 5: Wohnung, die auch von Kindern oder Jugendlichen bewohnt wird (Wertung). -/
  kinderImWohnbereich : Wertung
  /-- Z 6: Ort oder Zeit, für die die Gemeinde ein Verbot erlassen hat (§ 5 Abs 1). -/
  verordnungsVerbot : Bool

/-- Das Verbot der Z 4 mit seiner Ausnahme (Hausbesuche): greift nur, wenn fremde Wohnungen im Gebäude liegen und kein Hausbesuch vorliegt. -/
def Ort.verbotZ4 (o : Ort) : Bool := o.fremdeWohnungenImGebaeude && !o.hausbesuch

/-- Z 2: ein Verbot greift, wenn die Einrichtung höchstens 250 m entfernt ist; ohne Angabe `offen`. Nicht für Altlokale nach § 10 Abs 3
(Annahme im Dateikopf). -/
def Ort.verbotZ2 (o : Ort) : Wertung := Wertung.nicht (umkreisAusreichend o.meterZurEinrichtung)

/-- § 3 Abs 2 NÖ ProstG, soweit modelliert (Z 1 bis 6): `ja`, wenn **keines** der modellierten Verbote greift, `nein`, wenn eines feststeht, sonst
`offen`. Dass kein modelliertes Verbot greift, heißt nicht, dass der Ort sonst erlaubt ist. Die Ausnahme für Hausbesuche wirkt nur auf Z 4. -/
def Ort.keinVerbotModelliert (o : Ort) : Wertung :=
  Wertung.nicht
    (Wertung.oder o.aufdringlich
      (Wertung.oder o.verbotZ2
        (Wertung.oder o.haltestelleNah
          (Wertung.oder (Wertung.ofBool o.verbotZ4)
            (Wertung.oder o.kinderImWohnbereich (Wertung.ofBool o.verordnungsVerbot))))))

/-- Nicht-Leerheit: ein Ort ohne Verbot in 500 m Abstand: kein modelliertes Verbot. -/
example : (Ort.mk .nein (some 500) .nein false false .nein false).keinVerbotModelliert = .ja := by decide

/-- Nicht-Leerheit: ein Hausbesuch in einem Gebäude mit fremden Wohnungen: Z 4 greift nicht, ohne Hausbesuch greift es. -/
example : (Ort.mk .nein (some 500) .nein true true .nein false).keinVerbotModelliert = .ja := by decide
example : (Ort.mk .nein (some 500) .nein true false .nein false).keinVerbotModelliert = .nein := by decide

/-- Die Ausnahme für Hausbesuche (Z 4) hebt nur das Verbot der Z 4 auf: Für jeden Ort ist das Ergebnis mit
`hausbesuch := true` dasselbe wie bei einem Ort ohne fremde Wohnungen im Gebäude (Z 4 greift nicht), alle übrigen Merkmale gleich. -/
theorem ausnahme_nur_z4 (o : Ort) :
    { o with hausbesuch := true }.keinVerbotModelliert =
      { o with fremdeWohnungenImGebaeude := false, hausbesuch := false }.keinVerbotModelliert := by
  simp [Ort.keinVerbotModelliert, Ort.verbotZ2, Ort.verbotZ4]

/-- Beispiel: in 100 m Abstand zu einer Schule (Z 2) bleibt der Ort trotz Hausbesuch verboten. -/
example :
    (Ort.mk .nein (some 100) .nein true true .nein false).verbotZ4 = false ∧
    (Ort.mk .nein (some 100) .nein true true .nein false).keinVerbotModelliert = .nein := by decide

/-- Ein feststehendes Verbot schlägt offene Wertungen: in 100 m Abstand ist der Ort verboten, auch wenn die Aufdringlichkeit offen ist. -/
example : (Ort.mk .offen (some 100) .offen false false .offen false).keinVerbotModelliert = .nein := by decide

/-- Sind alle Unbestimmten offen und die Tatsachen ohne Verbot, bleibt das Ergebnis offen. -/
example : (Ort.mk .offen (some 500) .nein false false .nein false).keinVerbotModelliert = .offen := by decide

/-- § 6 Abs 1 NÖ ProstG: Höchststrafe in Euro für alle Verstöße des Absatzes (nicht nach Tatbeständen). -/
def hoechststrafe (wiederholt : Bool) : Nat := if wiederholt then 7200 else 3600

/-- Ersatzfreiheitsstrafe in Wochen (§ 6 Abs 1): 3 Wochen im Regelfall, 6 Wochen im Wiederholungsfall. -/
def ersatzfreiheitWochen (wiederholt : Bool) : Nat := if wiederholt then 6 else 3

/-- Die Wiederholung verdoppelt die Höchststrafe genau (entfaltet die Definition; die Beträge stehen so in § 6 Abs 1). -/
theorem strafe_verdoppelt : hoechststrafe true = 2 * hoechststrafe false := by decide

/-- Nicht-Leerheit: Ersatzfreiheitsstrafe bei Wiederholung sechs Wochen, sonst drei. -/
example : ersatzfreiheitWochen true = 6 ∧ ersatzfreiheitWochen false = 3 := by decide

end AustrianLawLean.NOeProstG
