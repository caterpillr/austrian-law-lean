import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MeldeG.Meldepflicht

/-!
# Familienzeitbonus: Anspruch, Familienzeit, Rahmenzeitraum und Antragsfrist (§§ 1 bis 3 FamZeitbG)

Familienzeitbonusgesetz (FamZeitbG), Gesetzesnummer 20009586. Fassung: RIS, geltende Fassung am
11. Dezember 2026, CC BY 4.0. § 1 (`NOR40184770`, ab 1. 3. 2017), § 2 (`NOR40255878`, ab 1. 11. 2023),
§ 3 (`NOR40269660`, ab 1. 7. 2025), § 12 (`NOR40279694`, ab 30. 7. 2026).

Zitate:
* **§ 1 FamZeitbG:** „Als Leistung wird nach Maßgabe dieses Bundesgesetzes ein Bonus für Väter während der
  Familienzeit gewährt.“
* **§ 2 Abs 1 FamZeitbG:** „Anspruch auf den Familienzeitbonus hat ein Vater (Adoptivvater, Dauerpflegevater)
  für sein Kind (Adoptivkind, Dauerpflegekind), sofern 1. für dieses Kind Anspruch auf Familienbeihilfe nach
  dem Familienlastenausgleichsgesetz 1967 (FLAG 1967), BGBl. Nr. 376, besteht und Familienbeihilfe für dieses
  Kind tatsächlich bezogen wird, 2. er, das Kind und der andere Elternteil den Mittelpunkt der
  Lebensinteressen im Bundesgebiet haben, 3. er sich im gesamten Anspruchszeitraum in Familienzeit (Abs. 4)
  befindet, 4. er, das Kind und der andere Elternteil im gemeinsamen Haushalt leben (Abs. 3), 5. er in den
  letzten 182 Tagen unmittelbar vor Bezugsbeginn durchgehend eine in Österreich kranken- und
  pensionsversicherungspflichtige Erwerbstätigkeit tatsächlich ausgeübt sowie in diesem Zeitraum keine
  Leistungen aus der Arbeitslosenversicherung erhalten hat, wobei sich Unterbrechungen von insgesamt nicht
  mehr als 14 Tagen nicht anspruchsschädigend auswirken, 6. er, das Kind und der andere Elternteil sich nach
  §§ 8 und 9 des Niederlassungs- und Aufenthaltsgesetzes (NAG), […] rechtmäßig in Österreich aufhalten, es sei
  denn, es handelt sich um österreichische Staatsbürger oder Personen, denen Asyl nach dem AsylG 2005 gewährt
  wurde, […]“
* **§ 2 Abs 2 FamZeitbG:** „Der Familienzeitbonus kann pro Geburt nur einmal bezogen werden. Ein gleichzeitiger
  Bezug von Familienzeitbonus und Kinderbetreuungsgeld durch dieselbe Person ist ausgeschlossen.“
* **§ 2 Abs 3 FamZeitbG:** „Ein gemeinsamer Haushalt im Sinne dieses Gesetzes liegt nur dann vor, wenn der
  Vater, das Kind und der andere Elternteil in einer dauerhaften Wohn- und Wirtschaftsgemeinschaft an
  derselben Wohnadresse leben und alle drei an dieser Adresse auch hauptwohnsitzlich gemeldet sind. Eine
  höchstens bis zu zehn Tagen verspätet erfolgte Hauptwohnsitzmeldung des Kindes an dieser Wohnadresse schadet
  nicht.“
* **§ 2 Abs 3a FamZeitbG:** „Bei einem medizinisch indizierten Krankenhausaufenthalt des Kindes wird bei
  persönlicher Pflege und Betreuung des Kindes durch den Vater und den anderen Elternteil im Mindestausmaß von
  jeweils durchschnittlich zwei Stunden täglich ausnahmsweise der gemeinsame Haushalt im Sinne des Abs. 3
  angenommen. Ein solcher Krankenhausaufenthalt des Kindes steht dem Vorliegen einer Familienzeit nach Abs. 4
  nicht entgegen.“
* **§ 2 Abs 3b FamZeitbG:** „Bei einem medizinisch indizierten Krankenhausaufenthalt des anderen Elternteils
  wird bei persönlicher Pflege und Betreuung des anderen Elternteils durch den Vater im Beisein des Kindes im
  Mindestausmaß von durchschnittlich zwei Stunden täglich ausnahmsweise der gemeinsame Haushalt im Sinne des
  Abs. 3 angenommen.“
* **§ 2 Abs 4 FamZeitbG:** „Als Familienzeit im Sinne dieses Gesetzes versteht man den Zeitraum zwischen 28 und
  31 Tagen (§ 3 Abs. 2), in dem sich ein Vater aufgrund der kürzlich erfolgten Geburt seines Kindes
  ausschließlich seiner Familie widmet und dazu die Erwerbstätigkeit (Abs. 1 Z 5) unterbricht, keine andere
  Erwerbstätigkeit ausübt, keine Leistungen aus der Arbeitslosenversicherung sowie keine Entgeltfortzahlung
  aufgrund von oder Leistungen bei Krankheit erhält.“
* **§ 3 Abs 2 FamZeitbG:** „Der Familienzeitbonus gebührt ausschließlich für eine ununterbrochene Dauer von 28,
  29, 30 oder 31 aufeinanderfolgenden Kalendertagen innerhalb eines Zeitraumes von 91 Tagen ab dem Tag der
  Geburt des Kindes.“
* **§ 3 Abs 3 FamZeitbG:** „Der Familienzeitbonus gebührt auf Antrag, frühestens ab dem Tag der Geburt des
  Kindes, […] Der Antrag muss, bei sonstigem Anspruchsverlust, spätestens binnen 121 Tagen ab dem Tag der
  Geburt des Kindes gestellt werden. Bei der Antragstellung ist die Anspruchsdauer festzulegen, diese kann
  ausschließlich 28, 29, 30 oder 31 Kalendertage betragen und kann binnen 182 Tagen ab der Geburt einmalig
  geändert werden.“
* **§ 12 Abs 7 FamZeitbG:** „§ 2 Abs. 3a und 3b, § 3 Abs. 3 sowie § 12 Abs. 5 in der Fassung des Bundesgesetzes
  BGBl. I Nr. 115/2023 treten mit 1. November 2023 in Kraft und sind auf Geburten nach dem 31. Oktober 2023
  anzuwenden.“

## Zählung der Tage (Lesart)

Das Modell zählt jeden Tag als Abstand zum Tag der Geburt: Tag 0 ist der Tag der Geburt. Das Gesetz sagt
„innerhalb eines Zeitraumes von 91 Tagen ab dem Tag der Geburt“ und „frühestens ab dem Tag der Geburt“; der
Bonus kann also schon am Tag der Geburt gebühren, und dieser Tag liegt im Zeitraum. Das Modell liest den
Zeitraum deshalb als die Tage 0 bis 90 (der Tag der Geburt ist der erste von 91 Tagen) und die Antragsfrist
ebenso als die Tage 0 bis 120 (`antragRechtzeitig`). Das ist eine **Lesart**: Das Gesetz ordnet die Zählung
nicht selbst an, und eine Rechtsprechung dazu fand die Suche nicht (`ris.py judikatur` mit den Suchworten
„Familienzeitbonus Tag der Geburt“, „Familienzeitbonus 91 Tagen“, „Familienzeitbonus 121 Tagen“ und
„91-Tage-Frist“ bei der Justiz: jeweils 0 Treffer). Eine Zählung wie in § 902 ABGB (der Tag des Ereignisses
zählt nicht mit) ergäbe je einen Tag mehr; `antragsfrist_lesarten_unterscheiden_sich_nur_am_tag_121` zeigt,
dass sich die beiden Lesarten bei der Antragsfrist nur an einem Tag unterscheiden.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FamZeitbG §2"` und `"FamZeitbG §3"` bei der Justiz (21 und 1 Treffer, alle
Rechtssätze gelesen). Verwendet:

* **RS0132835** (OGH 10 ObS 125/19h, ECLI:AT:OGH0002:2019:RS0132835): „Bei der Frist des § 3 Abs 3 Satz 2
  FamZeitbG handelt es sich um eine materiell-rechtliche Frist, sodass es zu ihrer Wahrung auf das Einlangen
  des Antrags beim Krankenversicherungsträger ankommt.“ → `Antrag`, `postlauf_zaehlt_nicht`.
* **RS0132552** (OGH 10 ObS 10/19x, ECLI:AT:OGH0002:2019:RS0132552): „Der Anspruch eines unselbständig
  erwerbstätigen Vaters auf Familienzeitbonus geht nicht dadurch verloren, dass der mit dem Dienstgeber
  vereinbarte Zeitraum der Unterbrechung der Erwerbstätigkeit wenige Tage über den Bezugszeitraum des
  Familienzeitbonus hinausgeht.“ → `Familienzeit.ueberhangGering`, `geringer_ueberhang_schadet_nicht`.
* **RS0133930** (OGH 10 ObS 157/21t, ECLI:AT:OGH0002:2022:RS0133930): Der Anspruch geht nicht verloren, wenn der
  Vater „im unmittelbaren Anschluss an den Zeitraum des Bezugs des Familienzeitbonus […] eine Karenz nach dem
  VKG in Anspruch nimmt“; **RS0134454** (OGH 10 ObS 88/23y, ECLI:AT:OGH0002:2023:RS0134454): „Eine Fortsetzung
  der unselbständigen Erwerbstätigkeit mit einem neuen Dienstgeber im Anschluss an die beabsichtigte
  Anspruchsdauer steht dem Anspruch auf Familienzeitbonus nicht entgegen.“ → `Anschluss`,
  `anschluss_unerheblich` (ausgewiesen: das Modell nimmt den Anschluss gar nicht als Eingabe).
* **RS0129363** (OGH 10 ObS 5/14d, ECLI:AT:OGH0002:2014:RS0129363; im RIS auch unter FamZeitbG § 2 Abs 1 Z 5
  verschlagwortet, der Text spricht vom KBGG): „Das Nichtbestehen einer sozialversicherungspflichtigen
  Erwerbstätigkeit zu Beginn des sechsmonatigen Zeitraums stellt daher keine ‚Unterbrechung‘ im Sinne des
  Gesetzes dar“. **Anwendung** auf die 182 Tage des § 2 Abs 1 Z 5 → `Vorbeschaeftigung.beginntOhneErwerb`,
  `luecke_am_anfang_schadet`.
* **RS0133594** (OGH 10 ObS 16/21g, ECLI:AT:OGH0002:2021:RS0133594): „Der Bezug von Bildungsteilzeitgeld gemäß
  § 26a AlVG ist keine (anspruchsschädliche) Leistung aus der Arbeitslosenversicherung im Sinn des § 2 Abs 1
  Z 5 FamZeitbG.“ → `AlvLeistung.bildungsteilzeitgeld`.
* **RS0132533** (OGH 10 ObS 121/18v, ECLI:AT:OGH0002:2019:RS0132533): „Den Eltern steht daher ab dem der
  Unterkunftnahme folgenden Tag insgesamt eine Frist von 13 Tagen für die noch ausständige Anmeldung des Kindes
  am gemeinsamen Hauptwohnsitz zur Verfügung.“ → `meldungUnschaedlich`, `meldung_drei_plus_zehn`.
* **RS0132377** (OGH 10 ObS 109/18d, ECLI:AT:OGH0002:2018:RS0132377): „Während des Krankenhausaufenthalts von
  Mutter und Kind nach der Geburt hat der Vater wegen Fehlens eines gemeinsamen Haushalts mit dem Kind keinen
  Anspruch auf Familienzeitbonus.“ Der Rechtssatz stammt von vor Abs 3b (in Kraft für Geburten nach dem
  31. 10. 2023); das Modell wendet ihn nur an, wo Abs 3b nicht greift und die Indikation verneint ist
  (`Tageslage.mutterUndKindImKrankenhaus`).
* **RS0133896** (OGH 10 ObS 82/21p, ECLI:AT:OGH0002:2022:RS0133896): „§ 2 Abs 3a FamZeitbG ist nur auf medizinisch
  indizierte Krankenhausaufenthalte des Kindes anzuwenden. Wurde das gesunde Kind gemeinsam mit dem erkrankten
  Elternteil aufgenommen, ist das Vorliegen eines gemeinsamen Haushalts nach der generellen Regel des § 2 Abs 3
  FamZeitbG zu prüfen.“ → Abs 3a nur bei `Tageslage.kindImKrankenhaus`.
* **RS0133955** (OGH 10 ObS 161/21f, ECLI:AT:OGH0002:2022:RS0133955): „Unterbricht der Vater für den gesamten
  beantragten Anspruchszeitraum, der zwischen 28 und 31 Tagen umfassen muss, seine Erwerbstätigkeit, um sich
  aus Anlass der Geburt eines Kindes seiner Familie zu widmen (Familienzeit), und fehlt es während des
  Antragszeitraums nur an einzelnen Tagen an der Erfüllung einer der sonstigen Anspruchsvoraussetzungen des § 2
  FamZeitbG, so besteht (nur) für die Tage, an denen alle Anspruchsvoraussetzungen erfüllt sind, ein
  anteiliger Anspruch auf Familienzeitbonus.“ → `pruefen`, `anteilig_hoechstens_dauer`,
  `ein_tag_ohne_haushalt_kostet_einen_tag`.
* **RS0133088** (OGH 10 ObS 113/19v, ECLI:AT:OGH0002:2020:RS0133088): „Wenn während des
  Krankenhausaufenthalts von Mutter und Kind kein Anspruch auf Familienzeitbonus besteht und die verbleibenden
  Tage, in der Familienzeit beansprucht wird, die vom Kläger gewählte Mindestbezugsdauer nicht erreichen,
  besteht kein Anspruch auf Familienzeitbonus.“ Dieser Rechtssatz und RS0133955 werden beide (auch) von
  10 ObS 161/21f, 10 ObS 60/22d, 10 ObS 109/22k und 10 ObS 44/26g getragen; die Entscheidungstexte sind nicht
  gelesen. **Lesart** des Modells, die beide verträgt: Die Familienzeit (die Unterbrechung der
  Erwerbstätigkeit) muss die ganze gewählte Dauer decken (§ 2 Abs 1 Z 3 „im gesamten Anspruchszeitraum“, sonst
  `keineFamilienzeit`, `familienzeit_kuerzer_als_dauer`); fehlt bei gedeckter Familienzeit an einzelnen Tagen
  der Haushalt, gebührt der Bonus anteilig. Siehe `## Nicht modelliert`.

## Befunde

* **Ein Tag ohne Haushalt kostet einen Tag, nicht den Bonus** (`ein_tag_ohne_haushalt_kostet_einen_tag`): Fehlt
  bei sonst erfüllten Voraussetzungen an einem Tag der gemeinsame Haushalt, gebühren nach RS0133955 genau die
  übrigen Tage. Allgemein ist die Zahl der Tage mit Anspruch nie größer als die gewählte Dauer
  (`anteilig_hoechstens_dauer`).
* **„durchschnittlich zwei Stunden täglich“ heißt im Schnitt** (`durchschnitt_gleicht_aus`): Ein Besuch von
  einer Stunde an einem Tag und drei Stunden am nächsten reicht nach Abs 3a, obwohl der erste Tag allein die zwei
  Stunden nicht erreicht. Die Grenze liegt bei 120 Minuten je Tag im Schnitt (`krankenhaus_grenze`).
* **Die Kindesmeldung hat 13 Tage Luft, drei aus dem Meldegesetz und zehn aus dem FamZeitbG**
  (`meldung_drei_plus_zehn`, `meldung_grenze`): Jede nach § 3 Abs 1 MeldeG rechtzeitige Anmeldung ist auch
  hier unschädlich (`meldeg_rechtzeitig_unschaedlich`), aber nicht umgekehrt (`meldeg_verspaetet_aber_unschaedlich`).
* **Der späteste Beginn hängt an der Dauer** (`spaetester_beginn`): Wer 28 Tage nimmt, muss spätestens am Tag 63
  nach der Geburt beginnen, wer 31 Tage nimmt, am Tag 60 (Lesart der Zählung oben).
* **Die Post zählt nicht** (`postlauf_zaehlt_nicht`): Ein am letzten Tag aufgegebener Antrag, der zwei Tage
  später einlangt, ist verspätet (RS0132835), anders als bei verfahrensrechtlichen Fristen nach § 33 Abs 3 AVG.
* **Höchstens 14 Tage Lücke vor dem Bezug** (`vorbeschaeftigung_grenze`): 14 Tage ohne Erwerbstätigkeit in den
  182 Tagen schaden nicht, 15 schon; eine Lücke am Anfang schadet immer (`luecke_am_anfang_schadet`).

## Nicht modelliert

* Adoptiv- und Dauerpflegekinder (frühester Beginn ab Übernahme, § 2 Abs 6), § 2 Abs 5 (Frau als Elternteil nach
  § 144 ABGB gilt als Vater; Vorrecht bei Zweifeln) und § 2 Abs 7 (Karenz nach dem VKG als gleichgestellte Zeit):
  Das Modell behandelt nur den leiblichen Vater mit Erwerbstätigkeit in den 182 Tagen.
* Geburten vor dem 1. November 2023 (Abs 3a und 3b in der älteren Fassung, RS0132950 zu Geburten vor 2019):
  `pruefen` liefert für sie `nichtModelliert`.
* Die Tatbestände „Mittelpunkt der Lebensinteressen“ (Z 2) und „rechtmäßiger Aufenthalt“ (Z 6) im Einzelnen; Z 2
  ist eine Wertung (`Wertung`), Z 6 eine festgestellte Tatsache; § 2 Abs 1 letzter Satz (Verweis auf § 2 Abs 1
  letzter Absatz KBGG).
* Die „dauerhaften Wohn- und Wirtschaftsgemeinschaft“ (RS0133073: tatsächlich aufgenommen und auf Dauer gewollt) und
  die Hauptwohnsitzmeldung von Vater und anderem Elternteil: Das Modell nimmt den Haushalt je Tag als Eingabe
  (`Tageslage`) und prüft nur die Meldung des Kindes und die Krankenhausfälle.
* Ob ein Überhang der Unterbrechung, der nicht mehr „wenige Tage“ ist, schadet: RS0132552 entscheidet nur den
  Fall weniger Tage; das Modell liefert sonst `offen`.
* Ob RS0133088 bei gedeckter Familienzeit noch etwas anderes verlangt als RS0133955 (Entscheidungstexte nicht
  gelesen, siehe oben); ebenso Leistungen aus der Arbeitslosenversicherung außer Bildungsteilzeitgeld, etwa das
  Weiterbildungszeitgeld (`AlvLeistung.andere` liefert `offen`, wenn sie keine eindeutige Geldleistung wie das
  Arbeitslosengeld ist).
* Die Änderung der Anspruchsdauer (§ 3 Abs 3 letzter Satz) nur als Frist (`aenderungRechtzeitig`); ihr Verhältnis
  zu schon ausgezahlten Beträgen nicht.
* Zuständigkeit, Verfahren, Auszahlung, Datenverarbeitung (§§ 4 bis 6, 8 bis 11).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FamZeitbG.Anspruch

open AustrianLawLean.Grundlagen.Wertung

/-! ## § 3 Abs 2 und 3: Dauer, Rahmenzeitraum, Antragsfrist -/

/-- § 3 Abs 2 und Abs 3 Satz 3 FamZeitbG: Die Anspruchsdauer beträgt „ausschließlich 28, 29, 30 oder 31
    Kalendertage“. -/
def dauerZulaessig (dauer : Nat) : Bool := 28 ≤ dauer && dauer ≤ 31

/-- § 3 Abs 2 FamZeitbG, Lesart der Zählung (Dateikopf): Ein Bezug ab Tag `beginn` (Tage nach der Geburt,
    Tag 0 = Tag der Geburt) über `dauer` Tage endet am Tag `beginn + dauer - 1` und liegt im Zeitraum der 91 Tage
    (Tage 0 bis 90), wenn `beginn + dauer ≤ 91`. -/
def imRahmen (beginn dauer : Nat) : Bool := beginn + dauer ≤ 91

/-- § 3 Abs 3 Satz 2 FamZeitbG, Lesart der Zählung (Dateikopf): Der Antrag, der am Tag `einlangen` (Tage nach
    der Geburt) beim Krankenversicherungsträger einlangt, ist rechtzeitig, wenn er spätestens am Tag 120
    einlangt (der Tag der Geburt ist der erste der 121 Tage). -/
def antragRechtzeitig (einlangen : Nat) : Bool := einlangen ≤ 120

/-- Die andere denkbare Zählung (wie § 902 ABGB: der Tag der Geburt zählt nicht mit), nur zum Vergleich. -/
def antragRechtzeitigOhneGeburtstag (einlangen : Nat) : Bool := einlangen ≤ 121

/-- § 3 Abs 3 Satz 3 FamZeitbG: Die Anspruchsdauer „kann binnen 182 Tagen ab der Geburt einmalig geändert
    werden“; Tag der Änderung `tag` (Tage nach der Geburt, gleiche Lesart der Zählung), `schonGeaendert` sagt,
    ob die Dauer schon einmal geändert wurde, `neueDauer` ist die neue Dauer. -/
def aenderungRechtzeitig (tag : Nat) (schonGeaendert : Bool) (neueDauer : Nat) : Bool :=
  tag ≤ 181 && !schonGeaendert && dauerZulaessig neueDauer

/-- Ein Antrag nach RS0132835: Für die Frist zählt das Einlangen beim Krankenversicherungsträger, nicht die
    Aufgabe zur Post. Beide Tage nach der Geburt gezählt. -/
structure Antrag where
  /-- Tag der Aufgabe zur Post (oder des Absendens). -/
  aufgabe : Nat
  /-- Tag des Einlangens beim Krankenversicherungsträger. -/
  einlangen : Nat
  deriving DecidableEq, Repr

/-- § 3 Abs 3 Satz 2 FamZeitbG mit RS0132835: rechtzeitig nach dem Tag des Einlangens. -/
def Antrag.rechtzeitig (a : Antrag) : Bool := antragRechtzeitig a.einlangen

/-- § 3 Abs 2: Die Dauer 28 bis 31 Tage ist beidseitig begrenzt: 27 und 32 sind nicht zulässig. -/
theorem dauer_grenzen :
    dauerZulaessig 27 = false ∧ dauerZulaessig 28 = true ∧
    dauerZulaessig 31 = true ∧ dauerZulaessig 32 = false := by decide

/-- Befund (Lesart der Zählung): Der späteste Beginn ist Tag `91 - dauer`; für 28 Tage Tag 63, für 31 Tage
    Tag 60. Für jede Dauer und jeden Beginn gilt: im Rahmen genau dann, wenn der Beginn höchstens `91 - dauer`
    ist (und die Dauer 91 nicht übersteigt). -/
theorem spaetester_beginn (beginn dauer : Nat) (h : dauer ≤ 91) :
    imRahmen beginn dauer = true ↔ beginn ≤ 91 - dauer := by
  unfold imRahmen
  simp only [decide_eq_true_eq]
  omega

/-- Grenzen des Rahmens: 28 Tage ab Tag 63 passen, ab Tag 64 nicht; 31 Tage ab Tag 60 passen, ab Tag 61 nicht. -/
theorem rahmen_grenzen :
    imRahmen 63 28 = true ∧ imRahmen 64 28 = false ∧
    imRahmen 60 31 = true ∧ imRahmen 61 31 = false := by decide

/-- Antragsfrist (Lesart): am Tag 120 rechtzeitig, am Tag 121 nicht mehr. -/
theorem antragsfrist_grenze : antragRechtzeitig 120 = true ∧ antragRechtzeitig 121 = false := by decide

/-- Die beiden Zählungen der Antragsfrist unterscheiden sich an genau einem Tag, dem Tag 121. -/
theorem antragsfrist_lesarten_unterscheiden_sich_nur_am_tag_121 (t : Nat) :
    antragRechtzeitig t ≠ antragRechtzeitigOhneGeburtstag t ↔ t = 121 := by
  unfold antragRechtzeitig antragRechtzeitigOhneGeburtstag
  by_cases h1 : t ≤ 120 <;> by_cases h2 : t ≤ 121 <;> simp [h1, h2] <;> omega

/-- Befund (RS0132835): Die Aufgabe zur Post spielt keine Rolle. Ein am Tag 120 aufgegebener Antrag, der am
    Tag 122 einlangt, ist verspätet; ein am Tag 115 aufgegebener, am Tag 120 eingelangter ist rechtzeitig.
    Für jeden Antrag hängt die Rechtzeitigkeit nur am Einlangen (ausgewiesen: folgt aus der Definition). -/
theorem postlauf_zaehlt_nicht :
    (∀ a b : Antrag, a.einlangen = b.einlangen → a.rechtzeitig = b.rechtzeitig) ∧
    Antrag.rechtzeitig ⟨120, 122⟩ = false ∧ Antrag.rechtzeitig ⟨115, 120⟩ = true := by
  refine ⟨?_, by decide, by decide⟩
  intro a b h
  simp [Antrag.rechtzeitig, h]

/-- § 3 Abs 3 Satz 3: Die Änderung der Dauer ist am Tag 181 noch möglich, am Tag 182 nicht mehr, und nur
    einmal. -/
theorem aenderung_grenzen :
    aenderungRechtzeitig 181 false 28 = true ∧ aenderungRechtzeitig 182 false 28 = false ∧
    aenderungRechtzeitig 100 true 28 = false ∧ aenderungRechtzeitig 100 false 32 = false := by decide

/-! ## § 2 Abs 1 Z 5: Erwerbstätigkeit in den 182 Tagen vor Bezugsbeginn -/

/-- Leistungen aus der Arbeitslosenversicherung in den 182 Tagen (§ 2 Abs 1 Z 5 FamZeitbG). -/
inductive AlvLeistung where
  /-- Keine Leistung. -/
  | keine
  /-- Bildungsteilzeitgeld nach § 26a AlVG: nicht anspruchsschädlich (RS0133594). -/
  | bildungsteilzeitgeld
  /-- Arbeitslosengeld (oder Notstandshilfe): Leistung aus der Arbeitslosenversicherung. -/
  | arbeitslosengeld
  /-- Eine andere Leistung nach dem AlVG (etwa Weiterbildungszeitgeld), deren Einordnung keine gelesene
      Quelle entscheidet. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Erwerbstätigkeit in den letzten 182 Tagen unmittelbar vor Bezugsbeginn (§ 2 Abs 1 Z 5 FamZeitbG). -/
structure Vorbeschaeftigung where
  /-- Zahl der Tage in den 182 Tagen ohne kranken- und pensionsversicherungspflichtige Erwerbstätigkeit
      (Unterbrechungen insgesamt). -/
  luecken : Nat
  /-- Der Zeitraum beginnt mit einem Tag ohne Erwerbstätigkeit; nach RS0129363 (Anwendung) ist das keine
      „Unterbrechung“. -/
  beginntOhneErwerb : Bool
  /-- Leistung aus der Arbeitslosenversicherung im Zeitraum. -/
  alv : AlvLeistung
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 5 FamZeitbG: durchgehend erwerbstätig, Unterbrechungen „von insgesamt nicht mehr als 14 Tagen“
    unschädlich, keine Leistungen aus der Arbeitslosenversicherung. Ergebnis als `Wertung`: `offen` nur bei
    einer Leistung `andere`, die sonst nichts entscheidet. -/
def Vorbeschaeftigung.erfuellt (v : Vorbeschaeftigung) : Wertung :=
  if v.beginntOhneErwerb || decide (14 < v.luecken) || v.alv == .arbeitslosengeld then .nein
  else if v.alv == .andere then .offen
  else .ja

/-- § 2 Abs 1 Z 5: 14 Tage Lücke schaden nicht, 15 schon. -/
theorem vorbeschaeftigung_grenze :
    Vorbeschaeftigung.erfuellt ⟨14, false, .keine⟩ = .ja ∧
    Vorbeschaeftigung.erfuellt ⟨15, false, .keine⟩ = .nein := by decide

/-- RS0129363 (Anwendung): Eine Lücke am Anfang des Zeitraums schadet immer, auch wenn sie kurz ist. -/
theorem luecke_am_anfang_schadet (l : Nat) (a : AlvLeistung) :
    Vorbeschaeftigung.erfuellt ⟨l, true, a⟩ = .nein := by
  simp [Vorbeschaeftigung.erfuellt]

/-- RS0133594: Bildungsteilzeitgeld schadet nicht, Arbeitslosengeld schon; eine andere Leistung lässt das Modell
    offen. -/
theorem alv_leistungen :
    Vorbeschaeftigung.erfuellt ⟨0, false, .bildungsteilzeitgeld⟩ = .ja ∧
    Vorbeschaeftigung.erfuellt ⟨0, false, .arbeitslosengeld⟩ = .nein ∧
    Vorbeschaeftigung.erfuellt ⟨0, false, .andere⟩ = .offen := by decide

/-! ## § 2 Abs 4: Familienzeit -/

/-- Was der Vater im unmittelbaren Anschluss an den Bezug tut. -/
inductive Anschluss where
  /-- Er kehrt zum bisherigen Dienstgeber zurück. -/
  | rueckkehr
  /-- Er geht in Karenz nach dem VKG (RS0133930). -/
  | karenzVKG
  /-- Er arbeitet bei einem neuen Dienstgeber weiter (RS0134454). -/
  | neuerDienstgeber
  deriving DecidableEq, Repr

/-- Die Unterbrechung der Erwerbstätigkeit und die übrigen Merkmale der Familienzeit (§ 2 Abs 4 FamZeitbG). Tage
    nach der Geburt. -/
structure Familienzeit where
  /-- Erster Tag der Unterbrechung der Erwerbstätigkeit. -/
  vonTag : Nat
  /-- Letzter Tag der Unterbrechung der Erwerbstätigkeit. -/
  bisTag : Nat
  /-- In der Unterbrechung eine andere Erwerbstätigkeit, Leistungen aus der Arbeitslosenversicherung,
      Entgeltfortzahlung aufgrund von oder Leistungen bei Krankheit (§ 2 Abs 4). -/
  schaedlicheEinkuenfte : Bool
  /-- Wertung nach RS0132552: Geht die Unterbrechung nur „wenige Tage“ über den Bezug hinaus? Nur bei einem
      Überhang von Bedeutung. Voreinstellung `offen` (sichtbar, entscheidet nichts). -/
  ueberhangGering : Wertung := .offen
  /-- Anschluss an den Bezug; das Modell wertet ihn nicht (RS0133930, RS0134454). -/
  anschluss : Anschluss := .rueckkehr
  deriving DecidableEq, Repr

/-- Tage der Unterbrechung außerhalb des Bezugs `beginn … beginn + dauer - 1` (vorher und nachher). -/
def Familienzeit.ueberhang (f : Familienzeit) (beginn dauer : Nat) : Nat :=
  (beginn - f.vonTag) + ((f.bisTag + 1) - (beginn + dauer))

/-- § 2 Abs 1 Z 3 und Abs 4 FamZeitbG: Der Vater ist „im gesamten Anspruchszeitraum“ in Familienzeit, wenn die
    Unterbrechung den ganzen Bezug deckt und keine schädlichen Einkünfte fließen. Ein Überhang der Unterbrechung
    schadet nach RS0132552 nicht, wenn er gering ist; sonst entscheidet das Modell nicht (`offen`). -/
def Familienzeit.pruefen (f : Familienzeit) (beginn dauer : Nat) : Wertung :=
  if f.schaedlicheEinkuenfte || decide (beginn < f.vonTag) || decide (f.bisTag + 1 < beginn + dauer) then .nein
  else if f.ueberhang beginn dauer = 0 then .ja
  else if f.ueberhangGering = .ja then .ja
  else .offen

/-- RS0132552: Ein geringer Überhang (hier drei Tage) schadet nicht; ohne Wertung bleibt er offen. -/
theorem geringer_ueberhang_schadet_nicht :
    Familienzeit.pruefen ⟨0, 33, false, .ja, .rueckkehr⟩ 0 31 = .ja ∧
    Familienzeit.pruefen ⟨0, 33, false, .offen, .rueckkehr⟩ 0 31 = .offen ∧
    Familienzeit.pruefen ⟨0, 30, false, .offen, .rueckkehr⟩ 0 31 = .ja := by decide

/-- RS0133930, RS0134454 (ausgewiesen: das Ergebnis hängt nach der Definition nicht vom Anschluss ab): Karenz
    nach dem VKG oder ein neuer Dienstgeber im Anschluss ändern nichts. -/
theorem anschluss_unerheblich (f : Familienzeit) (a : Anschluss) (beginn dauer : Nat) :
    ({ f with anschluss := a } : Familienzeit).pruefen beginn dauer = f.pruefen beginn dauer := rfl

/-- § 2 Abs 1 Z 3: Endet die Unterbrechung vor dem Ende des gewählten Bezugs, liegt keine Familienzeit vor. -/
theorem familienzeit_kuerzer_als_dauer (f : Familienzeit) (beginn dauer : Nat)
    (h : f.bisTag + 1 < beginn + dauer) : f.pruefen beginn dauer = .nein := by
  simp [Familienzeit.pruefen, h]

/-! ## § 2 Abs 3, 3a, 3b: gemeinsamer Haushalt -/

/-- § 2 Abs 3 Satz 2 FamZeitbG mit RS0132533: Die Hauptwohnsitzmeldung des Kindes (Tag `meldung`) nach der
    Unterkunftnahme an der gemeinsamen Adresse (Tag `nahme`) schadet nicht, wenn sie höchstens 13 Tage danach
    erfolgt (drei Tage nach § 3 Abs 1 MeldeG und zehn Tage Verspätung). -/
def meldungUnschaedlich (nahme meldung : Nat) : Bool := meldung ≤ nahme + 13

/-- Grenze: Meldung am 13. Tag nach der Unterkunftnahme unschädlich, am 14. nicht. -/
theorem meldung_grenze : meldungUnschaedlich 0 13 = true ∧ meldungUnschaedlich 0 14 = false := by decide

/-- Befund (RS0132533): Die 13 Tage sind die drei Tage des § 3 Abs 1 MeldeG plus die zehn Tage des § 2 Abs 3
    Satz 2 FamZeitbG. Für jeden Tag der Unterkunftnahme und der Meldung. -/
theorem meldung_drei_plus_zehn (n m : Nat) : meldungUnschaedlich n m = decide (m ≤ (n + 3) + 10) := by
  simp [meldungUnschaedlich, Nat.add_assoc]

/-- Jede nach § 3 Abs 1 MeldeG rechtzeitige Anmeldung ist für den Familienzeitbonus unschädlich. -/
theorem meldeg_rechtzeitig_unschaedlich (n m : Nat)
    (h : MeldeG.Meldepflicht.anmeldung n m = .rechtzeitig) : meldungUnschaedlich n m = true := by
  have := MeldeG.Meldepflicht.anmeldung_hoechstens_drei_tage_nach_einzug n m h
  simp [meldungUnschaedlich]
  omega

/-- Umgekehrt nicht: Eine Meldung am zehnten Tag ist nach dem MeldeG verspätet, schadet aber nicht. -/
theorem meldeg_verspaetet_aber_unschaedlich :
    MeldeG.Meldepflicht.anmeldung 0 10 = .verspaetet ∧ meldungUnschaedlich 0 10 = true := by decide

/-- Ein Krankenhausaufenthalt über `tage` Tage mit der Summe der Minuten persönlicher Pflege und Betreuung. -/
structure Aufenthalt where
  /-- Zahl der Tage des Aufenthalts. -/
  tage : Nat
  /-- Medizinisch indiziert? Wertung, ohne Voreinstellung. -/
  indiziert : Wertung
  /-- Minuten persönlicher Pflege und Betreuung durch den Vater, insgesamt über den Aufenthalt. -/
  minutenVater : Nat
  /-- Minuten persönlicher Pflege und Betreuung durch den anderen Elternteil, insgesamt (nur Abs 3a). -/
  minutenAndererElternteil : Nat
  deriving DecidableEq, Repr

/-- „Durchschnittlich zwei Stunden täglich“: Summe mindestens 120 Minuten mal Zahl der Tage. -/
def schnittZweiStunden (minuten tage : Nat) : Bool := 120 * tage ≤ minuten

/-- Lage an einem Tag des Bezugs, für den gemeinsamen Haushalt. -/
inductive Tageslage where
  /-- Vater, Kind und anderer Elternteil leben im gemeinsamen Haushalt nach Abs 3 (Eingabe). -/
  | gemeinsamerHaushalt
  /-- Kein gemeinsamer Haushalt nach Abs 3 (Eingabe), ohne Krankenhausaufenthalt. -/
  | keinHaushalt
  /-- Das Kind ist im Krankenhaus (Abs 3a). -/
  | kindImKrankenhaus (a : Aufenthalt)
  /-- Der andere Elternteil ist im Krankenhaus, das Kind nicht (Abs 3b; „im Beisein des Kindes“ ist hier
      `minutenVater`). -/
  | andererElternteilImKrankenhaus (a : Aufenthalt)
  /-- Der andere Elternteil ist im Krankenhaus und das gesunde Kind mit ihm (etwa nach der Geburt): Abs 3b für
      den anderen Elternteil, RS0132377 und RS0133896 sonst. -/
  | mutterUndKindImKrankenhaus (a : Aufenthalt)
  deriving DecidableEq, Repr

/-- Gemeinsamer Haushalt an einem Tag (§ 2 Abs 3, 3a, 3b FamZeitbG, Geburten nach dem 31. 10. 2023):
    * Abs 3a: Kind medizinisch indiziert im Krankenhaus, beide Eltern im Schnitt zwei Stunden täglich → ja;
      Schnitt verfehlt → nein; Indikation verneint → nein (dann ist das Kind schlicht nicht zu Hause, Lesart);
      Indikation offen → offen.
    * Abs 3b: anderer Elternteil medizinisch indiziert im Krankenhaus, Vater im Schnitt zwei Stunden täglich → ja;
      sonst offen (RS0133015 hatte vor Abs 3b bei einem unvorhersehbaren Aufenthalt den Haushalt bejaht; ob die
      allgemeine Regel nach Abs 3b noch so trägt, entscheidet das Modell nicht).
    * Mutter und gesundes Kind im Krankenhaus: Abs 3b wie oben → ja; ist die Indikation verneint oder der Schnitt
      verfehlt → nein (RS0132377, RS0133896: allgemeine Regel); Indikation offen → offen. -/
def Tageslage.haushalt : Tageslage → Wertung
  | .gemeinsamerHaushalt => .ja
  | .keinHaushalt => .nein
  | .kindImKrankenhaus a =>
      if schnittZweiStunden a.minutenVater a.tage && schnittZweiStunden a.minutenAndererElternteil a.tage then
        a.indiziert
      else .nein
  | .andererElternteilImKrankenhaus a =>
      if schnittZweiStunden a.minutenVater a.tage && a.indiziert == .ja then .ja else .offen
  | .mutterUndKindImKrankenhaus a =>
      if schnittZweiStunden a.minutenVater a.tage then a.indiziert else .nein

/-- Befund: Der Schnitt gleicht aus. Zwei Tage im Krankenhaus mit 60 und 180 Minuten Betreuung durch jeden
    Elternteil (zusammen 240 Minuten) erfüllen Abs 3a; eine Prüfung Tag für Tag hätte den ersten Tag verneint
    (60 < 120). -/
theorem durchschnitt_gleicht_aus :
    Tageslage.haushalt (.kindImKrankenhaus ⟨2, .ja, 60 + 180, 60 + 180⟩) = .ja ∧
    schnittZweiStunden 60 1 = false := by decide

/-- Grenze des Schnitts: 120 Minuten je Tag reichen, 119 nicht (hier über drei Tage: 360 und 359 Minuten). -/
theorem krankenhaus_grenze :
    Tageslage.haushalt (.kindImKrankenhaus ⟨3, .ja, 360, 360⟩) = .ja ∧
    Tageslage.haushalt (.kindImKrankenhaus ⟨3, .ja, 359, 360⟩) = .nein ∧
    Tageslage.haushalt (.mutterUndKindImKrankenhaus ⟨3, .ja, 360, 0⟩) = .ja ∧
    Tageslage.haushalt (.mutterUndKindImKrankenhaus ⟨3, .ja, 359, 0⟩) = .nein := by decide

/-- Alle Ausgänge der Haushaltsprüfung werden erreicht. -/
theorem haushalt_ausgaenge :
    Tageslage.haushalt .gemeinsamerHaushalt = .ja ∧ Tageslage.haushalt .keinHaushalt = .nein ∧
    Tageslage.haushalt (.mutterUndKindImKrankenhaus ⟨4, .nein, 600, 0⟩) = .nein ∧
    Tageslage.haushalt (.mutterUndKindImKrankenhaus ⟨4, .offen, 600, 0⟩) = .offen ∧
    Tageslage.haushalt (.andererElternteilImKrankenhaus ⟨2, .ja, 240, 0⟩) = .ja ∧
    Tageslage.haushalt (.andererElternteilImKrankenhaus ⟨2, .nein, 240, 0⟩) = .offen := by decide

/-! ## Gesamtprüfung -/

/-- Ein Antrag auf Familienzeitbonus mit dem Sachverhalt (Tage nach der Geburt). -/
structure Fall where
  /-- Geburt nach dem 31. Oktober 2023 (§ 12 Abs 7); ältere Geburten modelliert das Modell nicht. -/
  geburtNachOktober2023 : Bool
  /-- Erster Tag des Bezugs. -/
  beginn : Nat
  /-- Gewählte Anspruchsdauer. -/
  dauer : Nat
  /-- Tag des Einlangens des Antrags. -/
  einlangen : Nat
  /-- § 2 Abs 1 Z 1: Familienbeihilfe besteht und wird tatsächlich bezogen. -/
  familienbeihilfe : Bool
  /-- § 2 Abs 1 Z 2: Mittelpunkt der Lebensinteressen aller drei im Bundesgebiet (Wertung). -/
  mittelpunkt : Wertung
  /-- § 2 Abs 1 Z 6: rechtmäßiger Aufenthalt oder eine der Ausnahmen (festgestellt). -/
  aufenthalt : Bool
  /-- § 2 Abs 1 Z 5. -/
  vorbeschaeftigung : Vorbeschaeftigung
  /-- § 2 Abs 1 Z 3, Abs 4. -/
  familienzeit : Familienzeit
  /-- § 2 Abs 1 Z 4, Abs 3 bis 3b: Lage an jedem Tag des Bezugs, der Reihe nach (Länge `dauer`). -/
  tage : List Tageslage
  /-- § 2 Abs 2 Satz 1: Für diese Geburt schon bezogen. -/
  schonBezogen : Bool
  /-- § 2 Abs 2 Satz 2: Kinderbetreuungsgeld derselben Person im selben Zeitraum. -/
  kinderbetreuungsgeld : Bool
  deriving Repr

/-- Gründe, aus denen kein Anspruch besteht. -/
inductive Grund where
  | dauerUnzulaessig | ausserhalbRahmen | antragVerspaetet | keineFamilienbeihilfe | keinMittelpunkt
  | keinAufenthalt | keineVorbeschaeftigung | keineFamilienzeit | schonBezogen | kinderbetreuungsgeld
  /-- Die Tagesliste passt nicht zur Dauer (Eingabefehler). -/
  | tageNichtPassend
  /-- An keinem Tag des Bezugs besteht ein gemeinsamer Haushalt. -/
  | keinTagMitHaushalt
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  /-- Anspruch für `tage` Tage (nach RS0133955 anteilig, wenn an einzelnen Tagen der Haushalt fehlt). -/
  | anspruch (tage : Nat)
  /-- Kein Anspruch. -/
  | keinAnspruch (grund : Grund)
  /-- Eine Wertung ist offen; das Modell entscheidet nicht. -/
  | offen
  /-- Geburt vor dem 1. November 2023: nicht modelliert. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Zahl der Tage mit gemeinsamem Haushalt, `none`, wenn an einem Tag die Wertung offen ist. -/
def tageMitHaushalt : List Tageslage → Option Nat
  | [] => some 0
  | t :: ts =>
    match t.haushalt, tageMitHaushalt ts with
    | .offen, _ => none
    | _, none => none
    | .ja, some n => some (n + 1)
    | .nein, some n => some n

/-- Was die Prüfung vor dem Haushalt aufhält. -/
inductive Hindernis where
  /-- Geburt vor dem 1. November 2023. -/
  | nichtModelliert
  /-- Eine feste Voraussetzung fehlt. -/
  | grund (g : Grund)
  /-- Eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die festen Voraussetzungen nach §§ 2 und 3 FamZeitbG, die für den ganzen Bezug gelten müssen: Dauer,
    Rahmen, Antrag, Abs 2, Z 1, Z 2, Z 3 (Familienzeit), Z 5, Z 6. `none` heißt: alle erfüllt. -/
def hindernis (f : Fall) : Option Hindernis :=
  if f.tage.length ≠ f.dauer then some (.grund .tageNichtPassend)
  else if !f.geburtNachOktober2023 then some .nichtModelliert
  else if !dauerZulaessig f.dauer then some (.grund .dauerUnzulaessig)
  else if !imRahmen f.beginn f.dauer then some (.grund .ausserhalbRahmen)
  else if !antragRechtzeitig f.einlangen then some (.grund .antragVerspaetet)
  else if f.schonBezogen then some (.grund .schonBezogen)
  else if f.kinderbetreuungsgeld then some (.grund .kinderbetreuungsgeld)
  else if !f.familienbeihilfe then some (.grund .keineFamilienbeihilfe)
  else if !f.aufenthalt then some (.grund .keinAufenthalt)
  else if f.mittelpunkt = .nein then some (.grund .keinMittelpunkt)
  else if f.vorbeschaeftigung.erfuellt = .nein then some (.grund .keineVorbeschaeftigung)
  else if f.familienzeit.pruefen f.beginn f.dauer = .nein then some (.grund .keineFamilienzeit)
  else if f.mittelpunkt = .offen || f.vorbeschaeftigung.erfuellt = .offen
      || f.familienzeit.pruefen f.beginn f.dauer = .offen then some .offen
  else none

/-- Gesamtprüfung nach §§ 2 und 3 FamZeitbG für Geburten nach dem 31. 10. 2023. Die festen Voraussetzungen
    (`hindernis`) müssen ganz erfüllt sein; der Haushalt (Z 4) wird nach RS0133955 je Tag geprüft, und der Bonus
    gebührt für die Tage mit Haushalt (Lesart zu RS0133088 im Dateikopf). -/
def pruefen (f : Fall) : Ergebnis :=
  match hindernis f with
  | some .nichtModelliert => .nichtModelliert
  | some (.grund g) => .keinAnspruch g
  | some .offen => .offen
  | none =>
    match tageMitHaushalt f.tage with
    | none => .offen
    | some 0 => .keinAnspruch .keinTagMitHaushalt
    | some (n + 1) => .anspruch (n + 1)

/-- Die Tage mit Haushalt sind nie mehr als die Tage der Liste. -/
theorem tageMitHaushalt_le (ts : List Tageslage) (n : Nat) (h : tageMitHaushalt ts = some n) :
    n ≤ ts.length := by
  induction ts generalizing n with
  | nil => simp [tageMitHaushalt] at h; omega
  | cons t ts ih =>
    simp only [tageMitHaushalt] at h
    cases ht : t.haushalt <;> cases hr : tageMitHaushalt ts <;> simp [ht, hr] at h
    · have := ih _ hr; simp; omega
    · have := ih _ hr; simp; omega

/-- Ohne Hindernis passt die Tagesliste zur Dauer. -/
theorem hindernis_none_laenge (f : Fall) (h : hindernis f = none) : f.tage.length = f.dauer := by
  by_cases hl : f.tage.length = f.dauer
  · exact hl
  · rw [hindernis, ite_eq_left hl] at h
    cases h

/-- Befund (RS0133955): Ein Anspruch umfasst nie mehr Tage als die gewählte Dauer, für jeden Fall. -/
theorem anteilig_hoechstens_dauer (f : Fall) (n : Nat) (h : pruefen f = .anspruch n) : n ≤ f.dauer := by
  unfold pruefen at h
  cases hh : hindernis f with
  | some x => cases x <;> simp [hh] at h
  | none =>
    rw [← hindernis_none_laenge f hh]
    cases ht : tageMitHaushalt f.tage with
    | none => simp [hh, ht] at h
    | some k =>
      have := tageMitHaushalt_le _ _ ht
      cases k with
      | zero => simp [hh, ht] at h
      | succ k => simp [hh, ht] at h; omega

/-- Beispiel: ein Vater, Geburt im Dezember 2026, 31 Tage ab Tag 5, Antrag am Tag 20, alles erfüllt; `tage`
    gibt an jedem Tag den gemeinsamen Haushalt an, außer wo angegeben. -/
def beispiel (tage : List Tageslage) : Fall where
  geburtNachOktober2023 := true
  beginn := 5
  dauer := 31
  einlangen := 20
  familienbeihilfe := true
  mittelpunkt := .ja
  aufenthalt := true
  vorbeschaeftigung := ⟨0, false, .keine⟩
  familienzeit := ⟨5, 35, false, .offen, .karenzVKG⟩
  tage := tage
  schonBezogen := false
  kinderbetreuungsgeld := false

/-- Alle Tage mit Haushalt: Anspruch auf 31 Tage. -/
theorem beispiel_voll : pruefen (beispiel (List.replicate 31 .gemeinsamerHaushalt)) = .anspruch 31 := by decide

/-- Befund (RS0133955): Ein Tag ohne Haushalt (am ersten Tag) kostet genau einen Tag. -/
theorem ein_tag_ohne_haushalt_kostet_einen_tag :
    pruefen (beispiel (.keinHaushalt :: List.replicate 30 .gemeinsamerHaushalt)) = .anspruch 30 := by decide

/-- Ausgänge der Gesamtprüfung: verspäteter Antrag, Unterbrechung zu kurz, offene Indikation, kein Tag mit
    Haushalt, alte Geburt. -/
theorem pruefen_ausgaenge :
    pruefen { beispiel (List.replicate 31 .gemeinsamerHaushalt) with einlangen := 121 } =
      .keinAnspruch .antragVerspaetet ∧
    pruefen { beispiel (List.replicate 31 .gemeinsamerHaushalt) with
      familienzeit := ⟨5, 30, false, .offen, .rueckkehr⟩ } = .keinAnspruch .keineFamilienzeit ∧
    pruefen (beispiel (.mutterUndKindImKrankenhaus ⟨1, .offen, 240, 0⟩ ::
      List.replicate 30 .gemeinsamerHaushalt)) = .offen ∧
    pruefen (beispiel (List.replicate 31 .keinHaushalt)) = .keinAnspruch .keinTagMitHaushalt ∧
    pruefen { beispiel (List.replicate 31 .gemeinsamerHaushalt) with geburtNachOktober2023 := false } =
      .nichtModelliert := by decide

end AustrianLawLean.FamZeitbG.Anspruch
