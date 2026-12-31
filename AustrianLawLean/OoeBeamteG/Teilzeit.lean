import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NOeVKG.Karenzurlaub

/-!
# Oö. Landesbeamtengesetz 1993: Teilzeit zur Pflege oder Betreuung eines Kindes (§§ 67 bis 70)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landesbeamtengesetz 1993, Gesetzesnummer 10000419, Fassung am 31. Dezember 2026: § 67
(`LOO40024124`), § 68 (`LOO40000956`), § 69 (`LOO40007999`), § 70 (`LOO40015943`). § 67 gilt in dieser Fassung seit 1. August 2022;
davor (`LOO40015942`, historisch) lag die Altersgrenze beim siebenten Lebensjahr. Quelle aller Zitate: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0.

Zitate (Wortlaut der Fassung, Auslassungen mit „[…]“):
* **§ 67 Abs 2**: „Der Beamtin oder dem Beamten ist auf ihren oder seinen Antrag zur Pflege oder Betreuung 1. eines eigenen Kindes oder
  2. eines Wahl- oder Pflegekindes oder 3. eines sonstigen Kindes, das dem Haushalt der Beamtin oder des Beamten angehört, eine
  Teilzeitbeschäftigung bis längstens zur Vollendung des achten Lebensjahres oder einem späteren Schuleintritt des Kindes zu gewähren.“
* **§ 67 Abs 4**: „Ein Antrag auf Gewährung einer Teilzeitbeschäftigung nach Abs. 2 oder 3 ist jedenfalls abzuweisen, wenn die Beamtin
  oder der Beamte infolge der Teilzeitbeschäftigung aus wichtigen dienstlichen Gründen weder im Rahmen ihres oder seines bisherigen
  Arbeitsplatzes noch auf einem anderen ihrer oder seiner dienstrechtlichen Stellung zumindest entsprechenden Arbeitsplatz verwendet
  werden könnte.“
* **§ 67 Abs 6**: „Sofern dem Antrag der Beamtin oder des Beamten gemäß Abs. 5 seitens der Dienstbehörde nicht voll entsprochen wird,
  kann die Beamtin oder der Beamte der Dienstbehörde binnen einer Woche bekannt geben, dass sie oder er an Stelle der
  Teilzeitbeschäftigung gemäß Abs. 2 Karenz […], längstens jedoch bis zum Ablauf des zweiten Lebensjahres des Kindes, in Anspruch
  nehmen möchte.“
* **§ 69**: „Ein Beamter, dem eine Teilzeitbeschäftigung nach § 67 gewährt worden ist, darf über die für ihn maßgebende Wochendienstzeit
  hinaus zur Dienstleistung nur herangezogen werden, wenn die Dienstleistung zur Vermeidung eines Schadens unverzüglich notwendig ist
  und ein Bediensteter, der keine Teilzeitbeschäftigung in Anspruch nimmt, nicht zur Verfügung steht. Dies gilt nicht für Bezieherinnen
  und Bezieher von Verwendungszulagen […] sowie für Bezieherinnen und Bezieher einer Mehrleistungsvergütung“.
* **§ 70 Abs 2**: „Die Dienstbehörde hat auf Antrag der Beamtin oder des Beamten die vorzeitige Beendigung der Teilzeitbeschäftigung nach
  § 67 zu verfügen, wenn die Beamtin oder der Beamte eine Teilzeitbeschäftigung nach MSchG, Oö. MSchG oder Oö. VKG in Anspruch nimmt
  oder auf Antrag der Beamtin oder des Beamten, wenn gesundheitliche Gründe, aus denen die Teilzeitbeschäftigung zur Erhaltung der
  Dienstfähigkeit in Anspruch genommen wurde, nachträglich wegfallen.“

## Für wen (Personenkreis)

§ 1 Abs 1 Oö. LBG (ergänzend gelesen): Bedienstete in einem öffentlich-rechtlichen Dienstverhältnis zum Land Oberösterreich, nicht
Landeslehrerinnen und Landeslehrer. Das Modul nimmt dieses Dienstverhältnis an.

Ergänzend am 31. Dezember 2026 gelesen, hier nicht gerechnet:
* Vertragsbedienstete des Landes: § 25a Abs 3 Oö. LVBG (Anspruch bis zum achten Geburtstag oder späteren Schuleintritt), Abs 6 und 7
  (Ablehnung, Karenz nach dem Mutterschutzgesetz oder Väter-Karenzgesetz des Bundes); § 73 Abs 3 Oö. LVBG wendet das
  Väter-Karenzgesetz des Bundes an, nicht das Oö. VKG (§ 1 Oö. VKG: nur öffentlich-rechtliche Dienstverhältnisse zum Land).
* Gemeinden ohne eigenes Statut und Gemeindeverbände: § 107 Abs 2 Oö. GDG 2002 (Beamtinnen und Beamte) und § 106 Abs 3
  (Vertragsbedienstete) mit derselben Altersgrenze; § 28 Abs 1 Oö. GDG 2002 wendet für Beamtinnen und Beamte das Oö.
  Mutterschutzgesetz und das Oö. Väter-Karenzgesetz sinngemäß an.
* Nicht geprüft: Städte mit eigenem Statut (Linz, Wels, Steyr) und Gemeindebeamtinnen und -beamte im Altrecht (§ 1 Abs 1a Oö. GDG
  2002).

## Rechtsprechung

Gesucht: VwGH-Rechtssätze zu ‚Oö. LBG §67‘ (Normsuche, 2 Treffer). Beide Ra 2014/12/0017 betreffen § 67 Abs 3 und 5 und § 70 Abs 1
(damalige Fassungen), nicht den Anspruch nach Abs 2: »§ 67 Abs 5 legcit macht generell Beginn, Dauer, Ausmaß und Länge der Teilzeitbeschäftigung vom Antrag, den Interessen des Beamten sowie den dienstlichen Interessen abhängig«
(VwGH Ra 2014/12/0017, ECLI:AT:VWGH:2015:RA2014120017.L01). Die Volltextsuche (Entscheidungstexte)
und andere Gerichte sind nicht abgefragt.

## Annahmen

* ‚Vollendung des achten Lebensjahres‘: letzter Tag vor dem achten Geburtstag (`NOeVKG.Karenzurlaub.fristEnde`).
* Ein späterer Schuleintritt verlängert bis zu diesem Tag; ob der Tag des Eintritts selbst noch zählt, ist nicht geregelt.
* Die Woche des Abs 6 läuft ab der Bekanntgabe der Entscheidung; der Wortlaut nennt den Beginn nicht.
* Eine Übergangsregel zur Anhebung der Altersgrenze (LGBl 47/2023) ist in den gelesenen Übergangsbestimmungen nicht gefunden; die
  Fassung richtet sich nach dem gefragten Tag.

## Mutationsprüfung

Zwei Mutanten überleben und sind gleichwertig: das Vertauschen der Argumente von `Wertung.und` in `abzuweisen` und `anspruch` (die Verknüpfung
ist kommutativ).

## Nicht modelliert

* Das Ausmaß und die Lage der Teilzeit: Die Dienstbehörde berücksichtigt nach § 67 Abs 5 dienstliche Interessen und die Interessen der
  Beamtin oder des Beamten. Ein Mindestausmaß nennt der Text nicht.
* § 67 Abs 3 Satz 1 (Teilzeit ohne Kind, ‚kann‘), § 70 Abs 1 (vorzeitige Änderung, ‚kann‘) und Abs 3 (Wahrung verkürzter Zeiten).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 67 bis 70 Oö. LBG (Teilzeit fürs Kind), VwGH Ra 2014/12/0017 | `oolbg_anspruch_beispiele`, `karenzStatt_grenzen`

namespace AustrianLawLean.OoeBeamteG.Teilzeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.NOeVKG.Karenzurlaub (fristEnde)

/-- Die drei Kinder des § 67 Abs 2; beim sonstigen Kind zählt, ob es zum Haushalt gehört. -/
inductive Kind where
  | eigenes
  | wahlOderPflege
  | sonstiges (imHaushalt : Bool)
  deriving DecidableEq, Repr

/-- § 67 Abs 2 Z 1 bis 3.

@key 10000419/p67/abs2/z1
@key 10000419/p67/abs2/z2
@key 10000419/p67/abs2/z3 -/
def kindErfasst : Kind → Bool
  | .eigenes => true
  | .wahlOderPflege => true
  | .sonstiges h => h

theorem sonstiges_nur_im_haushalt : kindErfasst (.sonstiges true) = true ∧ kindErfasst (.sonstiges false) = false ∧
    kindErfasst .eigenes = true ∧ kindErfasst .wahlOderPflege = true := by decide +kernel

/-- Die Altersgrenze in Jahren am Tag `tag`: seit 1. August 2022 das achte Lebensjahr, davor (Fassung ab 2015) das siebente; vor 2015
`none` (nicht gerechnet). -/
def altersgrenzeJahre (tag : Datum) : Option Nat :=
  if Datum.lt tag ⟨2015, 1, 1⟩ then none
  else if Datum.lt tag ⟨2022, 8, 1⟩ then some 7
  else some 8

theorem altersgrenze_stichtage : altersgrenzeJahre ⟨2014, 12, 31⟩ = none ∧ altersgrenzeJahre ⟨2015, 1, 1⟩ = some 7 ∧
    altersgrenzeJahre ⟨2022, 7, 31⟩ = some 7 ∧ altersgrenzeJahre ⟨2022, 8, 1⟩ = some 8 := by decide +kernel

/-- § 67 Abs 2: Kommt der Tag `tag` zeitlich in Betracht? Bis zur Vollendung des achten Lebensjahres ja; danach nur bis zu einem späteren
Schuleintritt (`none`: Tag des Schuleintritts nicht bekannt, dann offen). Der Tag des Schuleintritts selbst bleibt offen. Vor der Geburt
nein, vor 2015 offen. -/
def zeitlich (geburt tag : Datum) (schuleintritt : Option Datum) : Wertung :=
  match altersgrenzeJahre tag with
  | none => .offen
  | some j =>
    if Datum.lt tag geburt then .nein
    else if Datum.le tag (fristEnde geburt (12 * j)) then .ja
    else match schuleintritt with
      | none => .offen
      | some s => if Datum.lt tag s then .ja else if tag = s then .offen else .nein

/-- § 67 Abs 4: abzuweisen ist, wenn die Beamtin oder der Beamte aus wichtigen dienstlichen Gründen weder am bisherigen noch auf einem
anderen gleichwertigen Arbeitsplatz in Teilzeit verwendet werden könnte.

@key 10000419/p67/abs4/satz1 -/
def abzuweisen (nichtAufBisherigem nichtAufAnderem : Wertung) : Wertung :=
  Wertung.und nichtAufBisherigem nichtAufAnderem

/-- § 67 Abs 2 bis 4: Besteht an diesem Tag Anspruch auf eine Teilzeit (auf Antrag, für die Pflege oder Betreuung des Kindes)? Ausmaß und
Lage sind damit nicht entschieden (Abs 5). Das gilt auch für bereits in Teilzeit pragmatisierte Beamtinnen und Beamte, die darunter gehen
wollen (Abs 3 Satz 3).

@key 10000419/p67/abs2/satz1
@key 10000419/p67/abs3/satz3 -/
def anspruch (kind : Kind) (geburt tag : Datum) (schuleintritt : Option Datum) (nichtAufBisherigem nichtAufAnderem : Wertung) : Wertung :=
  if kindErfasst kind then Wertung.und (zeitlich geburt tag schuleintritt) (abzuweisen nichtAufBisherigem nichtAufAnderem).nicht
  else .nein

theorem oolbg_anspruch_beispiele :
    anspruch .eigenes ⟨2027, 3, 1⟩ ⟨2035, 2, 28⟩ none .nein .nein = .ja ∧
    anspruch .eigenes ⟨2027, 3, 1⟩ ⟨2035, 3, 1⟩ none .nein .nein = .offen ∧
    anspruch .eigenes ⟨2027, 3, 1⟩ ⟨2035, 3, 1⟩ (some ⟨2035, 9, 3⟩) .nein .nein = .ja ∧
    anspruch .eigenes ⟨2027, 3, 1⟩ ⟨2035, 9, 3⟩ (some ⟨2035, 9, 3⟩) .nein .nein = .offen ∧
    anspruch .eigenes ⟨2027, 3, 1⟩ ⟨2035, 9, 4⟩ (some ⟨2035, 9, 3⟩) .nein .nein = .nein ∧
    anspruch .eigenes ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ none .ja .ja = .nein ∧
    anspruch .eigenes ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ none .ja .nein = .ja ∧
    anspruch .eigenes ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ none .offen .ja = .offen ∧
    anspruch (.sonstiges false) ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ none .nein .nein = .nein ∧
    anspruch .wahlOderPflege ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ none .nein .nein = .ja ∧
    anspruch .eigenes ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ none .nein .nein = .nein ∧
    anspruch .eigenes ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ none .nein .nein = .ja ∧
    anspruch .eigenes ⟨2008, 1, 1⟩ ⟨2014, 12, 31⟩ none .nein .nein = .offen ∧
    anspruch .eigenes ⟨2014, 8, 1⟩ ⟨2022, 7, 31⟩ (some ⟨2020, 9, 7⟩) .nein .nein = .nein ∧
    anspruch .eigenes ⟨2014, 8, 1⟩ ⟨2022, 8, 1⟩ (some ⟨2020, 9, 7⟩) .nein .nein = .nein ∧
    anspruch .eigenes ⟨2015, 8, 1⟩ ⟨2022, 8, 1⟩ (some ⟨2021, 9, 7⟩) .nein .nein = .ja := by decide +kernel

/-- § 67 Abs 5 Satz 1: Sind alle vier Angaben (Beginn, Dauer, Ausmaß, Lage) im Antrag?

@key 10000419/p67/abs5/satz1 -/
def antragVollstaendig (beginn dauer ausmass lage : Bool) : Bool := beginn && dauer && ausmass && lage

theorem antrag_braucht_alle_vier : antragVollstaendig true true true true = true ∧ antragVollstaendig false true true true = false ∧
    antragVollstaendig true false true true = false ∧ antragVollstaendig true true false true = false ∧
    antragVollstaendig true true true false = false := by decide +kernel

/-- § 67 Abs 6: Ist die Erklärung, statt der Teilzeit in Karenz zu gehen, rechtzeitig? Nur, wenn dem Antrag nicht voll entsprochen wurde; die
Woche läuft ab der Bekanntgabe der Entscheidung (Annahme). Vor der Bekanntgabe und vor 2000 ist das Ergebnis offen.

@key 10000419/p67/abs6/satz1 -/
def karenzStattRechtzeitig (r : Fristende.Regel) (k : Fristende.Fristkalender) (vollEntsprochen : Bool)
    (bekanntgabe erklaerung : Datum) : Wertung :=
  if vollEntsprochen then .nein
  else if Datum.lt erklaerung bekanntgabe || bekanntgabe.jahr < 2000 then .offen
  else (r.ende k (bekanntgabe.plusTage 7).toTag).rechtzeitig erklaerung.toTag

theorem karenzStatt_grenzen :
    karenzStattRechtzeitig .art5 Fristende.kalender2026 false ⟨2027, 4, 1⟩ ⟨2027, 4, 8⟩ = .ja ∧
    karenzStattRechtzeitig .art5 Fristende.kalender2026 false ⟨2027, 4, 1⟩ ⟨2027, 4, 9⟩ = .nein ∧
    karenzStattRechtzeitig .art5 Fristende.kalender2026 false ⟨2027, 4, 3⟩ ⟨2027, 4, 12⟩ = .ja ∧
    karenzStattRechtzeitig .art5 Fristende.kalender2026 true ⟨2027, 4, 1⟩ ⟨2027, 4, 2⟩ = .nein ∧
    karenzStattRechtzeitig .art5 Fristende.kalender2026 false ⟨2027, 4, 8⟩ ⟨2027, 4, 7⟩ = .offen ∧
    karenzStattRechtzeitig .art5 Fristende.kalender2026 false ⟨1999, 4, 1⟩ ⟨1999, 4, 2⟩ = .offen ∧
    karenzStattRechtzeitig .art5 Fristende.kalender2026 false ⟨1999, 12, 31⟩ ⟨2000, 1, 3⟩ = .offen ∧
    karenzStattRechtzeitig .art5 Fristende.kalender2026 false ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ = .ja ∧
    karenzStattRechtzeitig .art5 Fristende.kalender2026 false ⟨2000, 1, 5⟩ ⟨2000, 1, 6⟩ = .ja := by decide +kernel

/-- § 67 Abs 6: Letzter Tag, bis zu dem die Karenz statt der Teilzeit reicht (Ablauf des zweiten Lebensjahres). -/
def karenzEnde (geburt : Datum) : Datum := fristEnde geburt 24

/-- § 67 Abs 6: Ist ein Karenzzeitraum vom `beginn` bis `ende` (einschließlich) innerhalb der Grenze? Er darf kürzer als zwei Monate sein.

@key 10000419/p67/abs6/satz3
@key 10000419/p67/abs6/satz4
@key 10000419/p67/abs6/satz6 -/
def karenzStattZulaessig (geburt beginn ende : Datum) : Bool :=
  Datum.le beginn ende && Datum.le ende (karenzEnde geburt)

theorem karenz_bis_zweiter_geburtstag_auch_kurz :
    karenzStattZulaessig ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ = true ∧
    karenzStattZulaessig ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ ⟨2029, 2, 28⟩ = true ∧
    karenzStattZulaessig ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ ⟨2029, 3, 1⟩ = false ∧
    karenzStattZulaessig ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ ⟨2027, 6, 1⟩ = false := by decide +kernel

/-- § 69: Ist eine Heranziehung über die Wochendienstzeit nicht schon durch § 69 ausgeschlossen? Für Bezieher der genannten Zulagen oder
Vergütungen gilt die Einschränkung nicht; sonst braucht es beides: unverzügliche Notwendigkeit und niemanden in Vollzeit.

@key 10000419/p69/t1/satz1
@key 10000419/p69/t1/satz2
@key 10000419/p69/t1/satz3 -/
def mehrdienstNichtAusgeschlossen (zulageOderMehrleistungsverguetung schadenUnverzueglich vollzeitKraftVerfuegbar : Bool) : Bool :=
  zulageOderMehrleistungsverguetung || (schadenUnverzueglich && !vollzeitKraftVerfuegbar)

theorem mehrdienst_faelle : mehrdienstNichtAusgeschlossen false true false = true ∧
    mehrdienstNichtAusgeschlossen false true true = false ∧ mehrdienstNichtAusgeschlossen false false false = false ∧
    mehrdienstNichtAusgeschlossen true false true = true := by decide +kernel

/-- § 70 Abs 2: Muss die Dienstbehörde die Teilzeit vorzeitig beenden? Auf Antrag, wenn eine Elternteilzeit nach MSchG, Oö. MSchG oder
Oö. VKG genommen wird oder die gesundheitlichen Gründe wegfallen.

@key 10000419/p70/abs2/satz1
@key 10000419/p70/abs2/satz2
@key 10000419/p70/abs2/satz3 -/
def beendigungZwingend (antrag elternTeilzeitNachBundOderOoeGesetz gesundheitsgrundWeggefallen : Bool) : Bool :=
  antrag && (elternTeilzeitNachBundOderOoeGesetz || gesundheitsgrundWeggefallen)

theorem beendigung_nur_auf_antrag : beendigungZwingend true true false = true ∧ beendigungZwingend true false true = true ∧
    beendigungZwingend true false false = false ∧ beendigungZwingend false true true = false := by decide +kernel

/-! @nicht-modelliert 10000419/p67/abs1: Begriffsbestimmung (Teilzeit ist die Herabsetzung der Wochendienstzeit).
@nicht-modelliert 10000419/p67/abs1a: entfallen.
@nicht-modelliert 10000419/p67/abs3/satz1: Ermessen (‚kann gewährt werden‘), Teilzeit ohne Bezug zum Kind.
@nicht-modelliert 10000419/p67/abs3/satz2: Status eines bereits im Pragmatisierungsdekret festgelegten Ausmaßes, keine Frage des Anspruchs fürs Kind.
@nicht-modelliert 10000419/p67/abs3/satz4: betrifft die Erhöhung des Ausmaßes über das Dekret hinaus, nicht die Herabsetzung fürs Kind.
@nicht-modelliert 10000419/p67/abs4/satz2: Formvorschrift (schriftliche Begründung), keine Rechtsfolge genannt.
@nicht-modelliert 10000419/p67/abs5/satz2: Abwägung der Interessen durch die Dienstbehörde (Ermessen).
@nicht-modelliert 10000419/p67/abs6/satz2: Verweis auf die Karenzregeln von Oö. MSchG und MSchG.
@nicht-modelliert 10000419/p67/abs6/satz5: Verweis auf § 15 Abs 2 MSchG (Mindestdauer), den Abs 6 abbedingt; gerechnet in `karenzStattZulaessig`.
@nicht-modelliert 10000419/p67/abs7: Sonderregel für Beamtinnen in Betrieben (MSchG in der Fassung vor BGBl I 64/2004).
@nicht-modelliert 10000419/p68/t1: Rücksichtsgebot bei der Diensteinteilung ohne Rechtsfolge.
@nicht-modelliert 10000419/p69/t1/satz4: Änderungsvermerk (Anm.), kein Normtext.
@nicht-modelliert 10000419/p67/abs2/s1/satz1: Änderungsvermerk (Anm.), kein Normtext.
@nicht-modelliert 10000419/p67/abs2/s1/satz2: Änderungsvermerk (Anm.), kein Normtext.
@nicht-modelliert 10000419/p67/abs3/satz5: Änderungsvermerk (Anm.), kein Normtext.
@nicht-modelliert 10000419/p67/abs3/satz6: Änderungsvermerk (Anm.), kein Normtext.
@nicht-modelliert 10000419/p67/abs4/satz3: Änderungsvermerk (Anm.), kein Normtext.
@nicht-modelliert 10000419/p67/abs4/satz4: Änderungsvermerk (Anm.), kein Normtext.
@nicht-modelliert 10000419/p67/abs5/satz3: Änderungsvermerk (Anm.), kein Normtext.
@nicht-modelliert 10000419/p67/abs5/satz4: Änderungsvermerk (Anm.), kein Normtext.
@nicht-modelliert 10000419/p67/abs6/satz7: Änderungsvermerk (Anm.), kein Normtext.
@nicht-modelliert 10000419/p67/abs6/satz8: Änderungsvermerk (Anm.), kein Normtext.
@nicht-modelliert 10000419/p69/t1/satz5: Änderungsvermerk (Anm.), kein Normtext.
@nicht-modelliert 10000419/p70/abs2/satz4: Änderungsvermerk (Anm.), kein Normtext.
@nicht-modelliert 10000419/p70/abs2/satz5: Änderungsvermerk (Anm.), kein Normtext.
@nicht-modelliert 10000419/p70/abs1: Ermessen der Dienstbehörde (‚kann‘).
@nicht-modelliert 10000419/p70/abs3: Wahrung verkürzter Zeiten; das Modul führt keine früher genehmigten Zeiträume. -/

end AustrianLawLean.OoeBeamteG.Teilzeit
