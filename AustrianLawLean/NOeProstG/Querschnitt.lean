import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.LandesProstitution.Gemeinsam

/-!
# NÖ Prostitutionsgesetz (Querschnitt: Alter, Orte, Umkreis, Anzeige, Strafrahmen)

Fassung: RIS, NÖ Prostitutionsgesetz, LGBl. 4005-3, zuletzt geändert durch LGBl. Nr. 27/2021 (in Kraft seit
14. April 2021), abgefragt am 20. Dezember 2026. Gesetzesnummer 20000520, Dokumentnummern
der zitierten Bestimmungen: § 3 LNO40055595, § 4 LNO40055596, § 6 LNO40055598, § 10 LNO40055603.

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

§ 10 Abs 3 NÖ ProstG: „Für die zum Zeitpunkt des Inkrafttretens dieses Landesgesetzes in der Fassung LGBl. Nr. 27/2021
ordnungsgemäß angezeigten Prostitutionslokale nach § 4 findet § 3 Abs. 2 Z 2 letzter Spiegelstrich und Z 3 keine Anwendung.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* Abgefragt: `ris.py judikatur` mit den Suchworten „Prostitution“ (VfGH, VwGH, LVwG) und „Bordellbewilligung“
  (VwGH, LVwG). Die Ergebnisse zu Niederösterreich betreffen Gewerbe- und Güterbeförderungsrecht; kein
  Rechtssatz zu § 3, § 4 oder § 6 NÖ ProstG zu den hier modellierten Fragen. Rechtssätze zu früheren Fassungen nennt
  `NOeProstG.Verfahren`.

## Befunde

* **Die Altersgrenze ist im Wortlaut das 18. Lebensjahr (§ 3 Abs 1)** wie in der Steiermark; das Modell rechnet aus Geburtstag und
  Stichtag über `Grundlagen.Lebensalter` und prüft die Grenze am Vortag und am Tag des 18. Geburtstags (`verbot_grenze_18`).
* **Der Umkreis ist 250 Meter Luftlinie** (§ 3 Abs 2 Z 2) und damit kürzer als die 300 Meter in Kärnten.
  Die Listen unterscheiden sich: NÖ nennt Bahnhöfe, Kuranstalten und Jugendtreffs, Kärnten Kindergärten,
  Sanatorien sowie Alten- und Erholungsheime. Wohnungsprostitution ist in Niederösterreich über Z 4 geregelt.
  Das Modell erfasst nur die Entfernung, nicht die Liste. Ob eine Einrichtung genau 250 m entfernt noch im Umkreis liegt, sagt der Text nicht; die Lesart ist eine Eingabe
  (Voreinstellung offen). Bei 249 m greift das Verbot, bei 251 m nicht, genau bei 250 m gilt die Lesart (`umkreis_grenze`). Ohne Angabe der Entfernung ist das Ergebnis `offen`.
* **Die Anzeige ist „vorher“ zu erstatten (§ 4), ohne Frist in Tagen.** Anders als bei den Meldungen in Wien (§ 5 Abs 3 WPG 2011:
  Änderungen binnen einer Woche) oder in Kärnten (§ 8 Abs 2 lit d Z 1 K-PRG: Namen einen Tag vor der Ausübung) nennt § 4 keine Zahl von
  Tagen; das Modell rechnet deshalb keine Anzeigefrist. Die Pflichten sind verschieden (in NÖ die Anzeige des Lokals durch die
  Verfügungsberechtigten).
* **Die Ausnahme für Hausbesuche (Z 4) hebt nur das Verbot der Z 4 auf** (`ausnahme_nur_z4`, für jeden Ort, nicht nur im
  Beispiel): Das Ergebnis hängt von der Eingabe zum Hausbesuch nur über das Verbot der Z 4 ab; die Verbote der Z 1, 2, 3, 5 und 6 bleiben
  im Modell unberührt.
* **Altlokale (§ 10 Abs 3):** Für Prostitutionslokale, die beim Inkrafttreten der Fassung LGBl. Nr. 27/2021 (14. April 2021) nach § 4 ordnungsgemäß
  angezeigt waren, gelten der Umkreis (Z 2 letzter Spiegelstrich) und Z 3 nicht. Das Modell führt das als Tatsache im Ort (Feld ‚Altlokal‘) und rechnet es:
  Dann entfällt der Abstand zu den Einrichtungen (ihr Gebäude selbst bleibt verboten) und die Haltestellen-Regel (`altlokal_grenze`).
* **Der Wiederholungszuschlag verdoppelt die Höchststrafe genau (3.600 auf 7.200 Euro)**, wie bei der
  Wiener Meldepflicht des § 17 Abs 4 (die Beträge stehen so im Text; `strafe_verdoppelt` gibt die Beträge wieder).

## Nicht modelliert

* § 3 Abs 2 Z 1 (aufdringliche Weise, aufdringliche Kennzeichnung), Z 3 (unmittelbare Nähe zu Haltestellen) und Z 5 (Wohnungen, die auch
  von Kindern oder Jugendlichen bewohnt werden) sind unbestimmte Begriffe und kommen als Wertung in die Rechnung (Felder des Orts zur Aufdringlichkeit,
  zur Haltestelle und zu Kindern im Wohnbereich); das Modell entscheidet sie nicht. Z 6 (Orte und Zeiten nach einer Verordnung der Gemeinde nach
  § 5 Abs 1) ist eine Tatsache. Wer als Jugendlicher gilt, ist nicht gelöst.
* § 1 (Geltungsbereich) und § 2 (Begriffe Prostitution, Anbahnung, Gewerbsmäßigkeit, Prostitutionslokal): das Modell setzt voraus,
  dass Prostitution im Sinn des § 2 vorliegt.
* § 5 (Verordnungen der Gemeinde, Mitteilung der Anzeigen, eigener Wirkungsbereich), § 7 (Mitwirkung der Sicherheitsorgane), § 8 (Datenverwendung)
  und § 9 (Überwachung, Zutritt, Auskunft, Beweismittel) außer den Strafen.
* § 10 Abs 1 und 2 (Inkrafttreten 1984, Verordnungen). § 10 Abs 3 (Altlokale) ist über das Feld ‚Altlokal‘ gerechnet; ob ein Lokal „ordnungsgemäß angezeigt“ war, ist
  Tatsache der Eingabe.
* § 6 Abs 2 („Keine Verwaltungsübertretung liegt vor, wenn die jeweilige Tathandlung (Unterlassung) zugleich den Tatbestand einer in
  die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“, `LNO40055598`): Der Strafrahmen des Abs 1 gilt also nur, wenn keine
  gerichtlich strafbare Handlung vorliegt; die Funktion `hoechststrafe` gilt unter dieser Annahme (`NOeProstG.Verfahren.hoechststrafeNebenStrafrecht` nimmt sie als Eingabe). § 6 Abs 1 Z 1 bis 7 im Einzelnen:
  Die Höchststrafe ist für alle Tatbestände gleich; der Tatbestand selbst wird nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 6, 10 Abs 3 NÖ ProstG | `verbot_grenze_18`, `umkreis_grenze`, `noe_verbote_einzeln`, `altlokal_grenze`, `ausnahme_nur_z4`

namespace AustrianLawLean.NOeProstG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesProstitution.Gemeinsam

/-- § 3 Abs 1 NÖ ProstG: Anbahnung und Ausübung verboten, wer das 18. Lebensjahr noch nicht vollendet hat (aus Geburtstag und Stichtag über
`Grundlagen.Lebensalter` gerechnet) oder gegen wessen Prostitution pflegschaftsbehördliche Bedenken bestehen (Tatsache ohne Voreinstellung).
`none`: Stichtag vor der Geburt oder kein Kalendertag. -/
def verboten (geburt stichtag : Datum) (pflegschaftsBedenken : Bool) : Option Bool :=
  (unter18 geburt stichtag).map (fun u => u || pflegschaftsBedenken)

theorem verbot_grenze_18 :
    verboten ⟨2009, 3, 1⟩ ⟨2027, 2, 28⟩ false = some true ∧ verboten ⟨2009, 3, 1⟩ ⟨2027, 3, 1⟩ false = some false := by
  decide +kernel

/-- Nicht-Leerheit: pflegschaftsbehördliche Bedenken genügen auch bei Volljährigen. -/
example : verboten ⟨2000, 5, 5⟩ ⟨2027, 3, 1⟩ true = some true := by decide +kernel

/-- Ort der Ausübung oder Anbahnung nach § 3 Abs 2 NÖ ProstG, soweit modelliert. Unbestimmte Begriffe sind Wertungen (Voreinstellung offen,
wo die Eingabe nichts sagt), Tatsachen sind Pflichtfelder. -/
structure Ort where
  /-- Z 1: aufdringliche Weise oder aufdringliche Kennzeichnung (Wertung). -/
  aufdringlich : Wertung := .offen
  /-- Z 2: der Ort liegt in einem der genannten Gebäude oder Einrichtungen selbst (Tatsache). -/
  inEinrichtung : Bool
  /-- Z 2 letzter Spiegelstrich: Luftlinie in Metern zur nächsten genannten Einrichtung (`none`: nicht angegeben). -/
  meterZurEinrichtung : Option Nat
  /-- Lesart zu Z 2: liegt eine Einrichtung, die genau 250 m entfernt ist, noch im Umkreis von 250 m Luftlinie? (`ja`: ja; Voreinstellung offen). -/
  grenzeImUmkreis : Wertung := .offen
  /-- Z 3: unmittelbare Nähe zu einer Haltestelle öffentlicher Verkehrsmittel (Wertung). -/
  haltestelleNah : Wertung := .offen
  /-- Z 4: Gebäude mit Wohnungen, die nicht zur Prostitution genutzt werden, oder gemeinsamer Zugang. -/
  fremdeWohnungenImGebaeude : Bool
  /-- Z 4 Ausnahme: Wohnung jener Person, die die Dienste ausschließlich für sich in Anspruch nimmt (Hausbesuch). -/
  hausbesuch : Bool
  /-- Z 5: Wohnung, die auch von Kindern oder Jugendlichen bewohnt wird (Wertung). -/
  kinderImWohnbereich : Wertung := .offen
  /-- Z 6: Ort oder Zeit, für die die Gemeinde ein Verbot erlassen hat (§ 5 Abs 1). -/
  verordnungsVerbot : Bool
  /-- § 10 Abs 3: Prostitutionslokal, das beim Inkrafttreten der Fassung LGBl. Nr. 27/2021 ordnungsgemäß nach § 4 angezeigt war (Tatsache). -/
  altlokal : Bool

/-- Das Verbot der Z 4 mit seiner Ausnahme (Hausbesuche): greift nur, wenn fremde Wohnungen im Gebäude liegen und kein Hausbesuch vorliegt. -/
def Ort.verbotZ4 (o : Ort) : Bool := o.fremdeWohnungenImGebaeude && !o.hausbesuch

/-- Z 2: ein Verbot greift, wenn der Ort in einer der Einrichtungen liegt oder eine Einrichtung im Umkreis von 250 m Luftlinie liegt (Lesart zur Grenze genau bei
250 m als Eingabe); ohne Angabe der Entfernung `offen`. Für Altlokale (§ 10 Abs 3) gilt der Umkreis nicht; das Gebäude der Einrichtung selbst bleibt verboten. -/
def Ort.verbotZ2 (o : Ort) : Wertung :=
  Wertung.oder (Wertung.ofBool o.inEinrichtung)
    (if o.altlokal then .nein
     else Wertung.nicht (abstandAusreichend 250 o.grenzeImUmkreis o.meterZurEinrichtung))

/-- Z 3: unmittelbare Nähe zu sonstigen Haltestellen; für Altlokale (§ 10 Abs 3) gilt Z 3 nicht. -/
def Ort.verbotZ3 (o : Ort) : Wertung := if o.altlokal then .nein else o.haltestelleNah

/-- § 3 Abs 2 NÖ ProstG, soweit modelliert (Z 1 bis 6, mit § 10 Abs 3): `ja`, wenn **keines** der modellierten Verbote greift, `nein`, wenn eines feststeht, sonst
`offen`. Dass kein modelliertes Verbot greift, heißt nicht, dass der Ort sonst erlaubt ist. Die Ausnahme für Hausbesuche wirkt nur auf Z 4. -/
def Ort.keinVerbotModelliert (o : Ort) : Wertung :=
  Wertung.nicht
    (Wertung.oder o.aufdringlich
      (Wertung.oder o.verbotZ2
        (Wertung.oder o.verbotZ3
          (Wertung.oder (Wertung.ofBool o.verbotZ4)
            (Wertung.oder o.kinderImWohnbereich (Wertung.ofBool o.verordnungsVerbot))))))

/-- Nicht-Leerheit: ein Ort ohne Verbot in 500 m Abstand: kein modelliertes Verbot. -/
example : (Ort.mk .nein false (some 500) .offen .nein false false .nein false false).keinVerbotModelliert = .ja := by decide

/-- Nicht-Leerheit: ein Hausbesuch in einem Gebäude mit fremden Wohnungen: Z 4 greift nicht, ohne Hausbesuch greift es. -/
example : (Ort.mk .nein false (some 500) .offen .nein true true .nein false false).keinVerbotModelliert = .ja := by decide
example : (Ort.mk .nein false (some 500) .offen .nein true false .nein false false).keinVerbotModelliert = .nein := by decide

/-- Grenzen zu Z 2 (Umkreis von 250 m Luftlinie): bei 249 m greift das Verbot (`nein`), bei 251 m nicht (`ja`); genau bei 250 m folgt es der Lesart (`ja`: die
Einrichtung liegt noch im Umkreis, also `nein`; `nein`: `ja`; `offen`: `offen`). Ohne Angabe der Entfernung `offen`. -/
theorem umkreis_grenze :
    (Ort.mk .nein false (some 249) .offen .nein false false .nein false false).keinVerbotModelliert = .nein ∧
    (Ort.mk .nein false (some 251) .offen .nein false false .nein false false).keinVerbotModelliert = .ja ∧
    (Ort.mk .nein false (some 250) .offen .nein false false .nein false false).keinVerbotModelliert = .offen ∧
    (Ort.mk .nein false (some 250) .ja .nein false false .nein false false).keinVerbotModelliert = .nein ∧
    (Ort.mk .nein false (some 250) .nein .nein false false .nein false false).keinVerbotModelliert = .ja ∧
    (Ort.mk .nein false none .offen .nein false false .nein false false).keinVerbotModelliert = .offen := by decide

/-- Jedes der übrigen modellierten Verbote schließt für sich aus (`nein`), auch wenn die anderen offen sind: Aufdringlichkeit (Z 1), Haltestelle (Z 3), Kinder im Wohnbereich (Z 5)
und ein Verbot der Gemeinde nach § 5 Abs 1 (Z 6). -/
theorem noe_verbote_einzeln :
    (Ort.mk .ja false (some 500) .offen .nein false false .nein false false).keinVerbotModelliert = .nein ∧
    (Ort.mk .nein false (some 500) .offen .ja false false .nein false false).keinVerbotModelliert = .nein ∧
    (Ort.mk .nein false (some 500) .offen .nein false false .ja false false).keinVerbotModelliert = .nein ∧
    (Ort.mk .nein false (some 500) .offen .nein false false .nein true false).keinVerbotModelliert = .nein ∧
    (Ort.mk .nein true (some 500) .offen .nein false false .nein false false).keinVerbotModelliert = .nein := by decide

/-- Altlokale (§ 10 Abs 3): in 100 m Abstand zu einer Schule und in unmittelbarer Nähe einer Haltestelle greifen Umkreis und Z 3 nicht; liegt der Ort aber in der
Einrichtung selbst, bleibt das Verbot. Ohne Altlokal greifen beide. -/
theorem altlokal_grenze :
    (Ort.mk .nein false (some 100) .offen .ja false false .nein false true).keinVerbotModelliert = .ja ∧
    (Ort.mk .nein true (some 0) .offen .ja false false .nein false true).keinVerbotModelliert = .nein ∧
    (Ort.mk .nein false (some 100) .offen .nein false false .nein false false).keinVerbotModelliert = .nein ∧
    (Ort.mk .nein false (some 500) .offen .ja false false .nein false false).keinVerbotModelliert = .nein := by decide

/-- Die Ausnahme für Hausbesuche (Z 4) hebt nur das Verbot der Z 4 auf: Für jeden Ort ist das Ergebnis mit
der Eingabe „Hausbesuch“ dasselbe wie bei einem Ort ohne fremde Wohnungen im Gebäude (Z 4 greift nicht), alle übrigen Merkmale gleich. -/
theorem ausnahme_nur_z4 (o : Ort) :
    { o with hausbesuch := true }.keinVerbotModelliert =
      { o with fremdeWohnungenImGebaeude := false, hausbesuch := false }.keinVerbotModelliert := by
  simp [Ort.keinVerbotModelliert, Ort.verbotZ2, Ort.verbotZ3, Ort.verbotZ4]

/-- Beispiel: in 100 m Abstand zu einer Schule (Z 2) bleibt der Ort trotz Hausbesuch verboten. -/
example :
    (Ort.mk .nein false (some 100) .offen .nein true true .nein false false).verbotZ4 = false ∧
    (Ort.mk .nein false (some 100) .offen .nein true true .nein false false).keinVerbotModelliert = .nein := by
  decide

/-- Ein feststehendes Verbot schlägt offene Wertungen: in 100 m Abstand ist der Ort verboten, auch wenn die Aufdringlichkeit offen ist. -/
example : (Ort.mk .offen false (some 100) .offen .offen false false .offen false false).keinVerbotModelliert = .nein := by decide

/-- Sind alle Unbestimmten offen und die Tatsachen ohne Verbot, bleibt das Ergebnis offen. -/
example : (Ort.mk .offen false (some 500) .offen .nein false false .nein false false).keinVerbotModelliert = .offen := by decide

/-- § 6 Abs 1 NÖ ProstG: Höchststrafe in Euro für alle Verstöße des Absatzes (nicht nach Tatbeständen). -/
def hoechststrafe (wiederholt : Bool) : Nat := if wiederholt then 7200 else 3600

/-- Ersatzfreiheitsstrafe in Wochen (§ 6 Abs 1): 3 Wochen im Regelfall, 6 Wochen im Wiederholungsfall. -/
def ersatzfreiheitWochen (wiederholt : Bool) : Nat := if wiederholt then 6 else 3

/-- Die Beträge des § 6 Abs 1 (ausgewiesen: gibt die Definitionen wieder): Die Wiederholung verdoppelt die Höchststrafe genau (3.600 auf 7.200 Euro), die
Ersatzfreiheitsstrafe steigt von drei auf sechs Wochen. -/
theorem strafe_verdoppelt :
    hoechststrafe true = 2 * hoechststrafe false ∧ ersatzfreiheitWochen true = 6 ∧ ersatzfreiheitWochen false = 3 := by decide

end AustrianLawLean.NOeProstG
