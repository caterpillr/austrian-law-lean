import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Jagdgesetz 1986: Jagdschutzpersonal (§§ 34, 35 und 82f)

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20000850, Abruf 28. Dezember 2026. Dokumentnummern: § 34 (`LST40032039`),
§ 35 (`LST40018197`), § 82f (`LST40018234`), § 84 (`LST40036289`).

Zitate (wörtlich):
* **§ 34 Abs 2:** „Die Bestellung erfolgt jeweils längstens für die Dauer einer Jagdpachtperiode.“ und „Bei einer Jagdgebietsgröße
  von über 2.500 Hektar sind für die Jagdaufsicht tunlichst Berufsjäger heranzuziehen.“
* **§ 34 Abs 4:** „muss das zu bestellende Jagdaufsichtsorgan die Pächterfähigkeit gemäß § 15 besitzen oder die
  Berufsjägerprüfung erfolgreich abgelegt haben.“
* **§ 34 Abs 5 (Satz 3):** „Liegt die Ablegung der Aufsichtsjägerprüfung länger als fünf Jahre zurück, ist dem Antrag auf
  Bestellung dieses Aufsichtsorganes außerdem eine Bestätigung über die Teilnahme an einem Kurs gemäß Abs. 10, der nicht länger
  als fünf Jahre zurückliegen darf, vorzulegen.“
* **§ 34 Abs 9:** „Kommt die/der Jagdausübungsberechtigte ihrer/seiner Verpflichtung zur Namhaftmachung von
  Jagdaufsichtsorganen trotz Aufforderung binnen einer Frist von einem Monat nicht nach, so hat die Behörde ersatzweise
  Jagdaufsichtsorgane in erforderlicher Anzahl zu bestellen.“
* **§ 34 Abs 11:** „wenn nicht rechtzeitig längstens alle fünf Jahre der Behörde eine Bestätigung über den Besuch eines
  Weiterbildungskurses innerhalb der letzten fünf Jahre gemäß Abs. 10 vorgelegt wird.“
* **§ 35 Abs 1 Z 3:** „festzunehmen, wenn der Betretene dem anhaltenden Organ unbekannt ist, sich nicht ausweist und seine
  Identität auch sonst nicht sofort feststellbar ist,“
* **§ 82f Abs 1 (Satz 3):** „Sofern sie nicht innerhalb von 5 Jahren nach Inkrafttreten der Novelle LGBl. Nr. 9/2015 an
  Fortbildungskursen gemäß § 34 Abs. 10 teilnehmen und dies der Behörde innerhalb dieser Fünfjahresfrist bescheinigen,
  erlischt ihre Bestellung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fassung des § 34 gilt seit 6. Februar 2024 (LGBl. Nr. 21/2024 änderte Abs 9, § 84 Abs 22). Die Funktionen zu § 34 mit einem
Tag als Eingabe geben davor `none`; `eignungAbs4` und `pruefungsnachweis` sind Teilprüfungen ohne eigenen Stichtag (den prüft
`bestellbar`), `freilassen` hat keinen. § 35 in der Fassung LGBl. Nr. 9/2015 gilt seit 6. Februar 2015 (§ 84 Abs 17); frühere Fassungen sind
nicht modelliert. § 82f betrifft nur Bestellungen vor diesem Tag; die Funktion dazu gibt für Tage vor dem 6. Februar 2015
`none`.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (VwGH, je Bestimmung): § 34 acht Rechtssätze, § 35 zwei, § 82f und § 84 keine.

* VwGH 24. Mai 2016, Ro 2014/03/0048, ECLI:AT:VWGH:2016:RO2014030048.J02 und J04: Jagdschutzorgane vollziehen das Jagdgesetz;
  ihre Befugnisse beziehen sich grundsätzlich auf das Jagdgebiet, für das sie bestellt sind.
* Dieselbe Entscheidung, J07 und J08, zum Ende der Bestätigung mit Ablauf der Jagdpachtperiode: ergangen zur früheren
  Fassung, nach der der Jagdausübungsberechtigte bestellte und die Behörde bestätigte (damals § 34 Abs 9 über den
  Amtsverlust). Die gelesene Fassung lässt die Behörde nach dem StAOG bestellen; § 34 Abs 9 regelt jetzt die Ersatzbestellung.
  Die Rechtssätze sind nicht übertragen; die Dauer steht in `bestellungsdauerZulaessig`.

## Befunde

* **Die Kursbestätigung braucht nur, wessen Aufsichtsjägerprüfung mehr als fünf Jahre alt ist (`kurs_grenze`).**
* **Über 2 500 Hektar ist der Berufsjäger nur eine Sollvorschrift (`berufsjaeger_grenze_stmk_jagd`):** „tunlichst“.
* **Festgenommen werden darf nur, wer alle drei Merkmale erfüllt (`festnahme_identitaet`).**

## Annahmen

Die Befugnisse nach § 35 setzen voraus, dass das Organ in Ausübung seines Dienstes und in dem Jagdgebiet handelt, für das es
bestellt ist (Ro 2014/03/0048 J04); beides ist keine Eingabe. § 35 gibt die Befugnisse „zusätzlich“ zu § 7 StAOG: Ein `false`
heißt nur ‚nicht nach § 35 erlaubt‘; § 7 StAOG, Notwehr (§ 3 StGB) und Anhalterechte nach anderen Gesetzen bleiben unberührt.

## Nicht geprüft

Die Funktionen zu den Befugnissen (Festnahme, Abnahme, Durchsuchung, Waffengebrauch) prüfen nur die Merkmale des Jagdgesetzes. Ob der Eingriff
zum Zweck der Maßnahme außer Verhältnis steht (ein Freiheitsentzug darf das nach Art 1 Abs 3 PersFrG nicht), das Hausrecht und die verlangte
Schonung der Person sind keine Eingaben: `true` heißt nur, dass die Merkmale vorliegen.

## Nicht modelliert

* Die Voraussetzungen der §§ 3 und 4 StAOG (Aufsichtsorgangesetz) und dessen Befugnisse nach § 7: nicht gelesen.
* Der Inhalt der Prüfung und der Kurse (Verordnungen nach Abs 8 und 10), die Höhe des Aufwandersatzes (Abs 9, GebAG).
* § 34 Abs 1 (Pflicht zur Namhaftmachung, Meldepflichten), Abs 3 (Verzeichnis), Abs 10.
* Das Töten wild jagender Hunde und Katzen (§ 60) und die Anzeigepflicht samt den weiteren Befugnissen nach § 76.
* Die waffenrechtlichen Vorschriften (§ 35 Abs 1 Z 1).

Keine Rechtsauskunft. Siehe README.

## Nicht modellierte Stellen

* @nicht-modelliert 20000850/p34/abs2/satz1: Zuständigkeit und Antragsverfahren; die persönlichen Voraussetzungen stehen in
  `bestellbar`.
* @nicht-modelliert 20000850/p34/abs2/satz2: Verweis auf das StAOG, das nicht modelliert ist; seine Voraussetzungen sind in `bestellbar`
  die Wertung `staog`.
* @nicht-modelliert 20000850/p35/abs1/satz1: Einleitungssatz; die Befugnisse nach § 7 StAOG sind nicht modelliert, die eigenen stehen
  je Ziffer.
* @nicht-modelliert 20000850/p34/abs3: Verzeichnis der Bezirksverwaltungsbehörde und Meldung von Veränderungen ohne Frist in Tagen.
* @nicht-modelliert 20000850/p34/abs8: Verordnungsermächtigung; die Zulassung zur Prüfung (nur Pächterfähige) ist nicht modelliert.
* @nicht-modelliert 20000850/p34/abs9/satz2: Aufwandersatz an die ersatzweise bestellten Organe: angemessen, ohne Zahl.
* @nicht-modelliert 20000850/p34/abs9/satz3: Festsetzung des Betrags durch die Behörde nach dem Gebührenanspruchsgesetz.
* @nicht-modelliert 20000850/p35/abs2/satz1: Übergabe an die Behörde ohne Verzug: keine gerechnete Frist.
* @nicht-modelliert 20000850/p35/abs2/satz4: Schonung der Person bei Festnahme und Vorführung: Verhaltensregel ohne genannte Rechtsfolge.
* @nicht-modelliert 20000850/p35/abs2/satz7: Fassungsvermerk.
* @nicht-modelliert 20000850/p34/abs10: Weiterbildungskurse und Verordnungsermächtigung.
* @nicht-modelliert 20000850/p34/abs1: Pflicht zur Namhaftmachung und Meldepflichten ohne Zahl oder Frist.
* @nicht-modelliert 20000850/p82f/abs2: Übergang für Jagdgebietsfeststellungen: kein Jagdschutz.
* @nicht-modelliert 20000850/p82f/abs3: Übergang für Verpachtungen: kein Jagdschutz.
-/

-- Modultabelle: §§ 34, 35, 82f Stmk JagdG | `kurs_grenze`, `ersatzbestellung_grenze_stmk_jagd`

namespace AustrianLawLean.StmkJagdG.Jagdschutz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33 rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der gelesenen Fassung des § 34 (LGBl. Nr. 21/2024, § 84 Abs 22). -/
def giltAb : Datum := ⟨2024, 2, 6⟩

/-- Beginn der Fassung LGBl. Nr. 9/2015 (§ 84 Abs 17): § 35 und § 82f. -/
def novelle2015 : Datum := ⟨2015, 2, 6⟩

/-- Angaben zu einer Person, die als Jagdaufsichtsorgan bestellt werden soll. `paechterfaehig`: Pächterfähigkeit nach § 15
    (Eingabe). `berufsjaegerpruefung`: die steirische Berufsjägerprüfung, die nach Abs 6 lit a auch von der Aufsichtsjägerprüfung
    enthebt (Abs 4 nennt die Berufsjägerprüfung ohne diesen Zusatz; Prüfungen anderer Länder sind hier keine Eingabe). `forstpruefung`: eine der Staatsprüfungen nach Abs 6 lit b oder c. `aufsichtsjaegerpruefung` und `kurs`: Tag der
    Prüfung und des letzten Weiterbildungskurses. `fremdePruefung`: Prüfung eines anderen Landes, die den steirischen
    Vorschriften entspricht (Abs 7). `rechtlicherTeil`: Tag, an dem der rechtliche Teil der steirischen Prüfung bestanden wurde.
    `staog`: die Voraussetzungen der §§ 3 und 4 StAOG (nicht modelliert). -/
structure Kandidat where
  paechterfaehig : Bool
  berufsjaegerpruefung : Bool
  forstpruefung : Bool
  aufsichtsjaegerpruefung : Option Datum
  kurs : Option Datum
  fremdePruefung : Bool
  rechtlicherTeil : Option Datum
  staog : Wertung := .offen
  deriving Repr

/-- § 34 Abs 4: Pächterfähigkeit oder Berufsjägerprüfung.
    @key 20000850/p34/abs4 -/
def eignungAbs4 (k : Kandidat) : Bool := k.paechterfaehig || k.berufsjaegerpruefung

/-- Ein Weiterbildungskurs, der am Tag `antrag` nicht länger als fünf Jahre zurückliegt (§ 34 Abs 5 Satz 3). -/
def kursAktuell (kurs : Option Datum) (antrag : Datum) : Bool :=
  match kurs with
  | none => false
  | some c => Datum.le c antrag && Datum.le antrag (Datum.plusJahre c 5)

/-- § 34 Abs 5 bis 7: Ist der Prüfungsnachweis für einen Antrag am Tag `antrag` erbracht? Die Berufsjäger- und die
    Forstprüfungen entheben (Abs 6). Die steirische Aufsichtsjägerprüfung genügt; liegt sie länger als fünf Jahre zurück,
    braucht es außerdem einen Kurs, der nicht länger als fünf Jahre zurückliegt (Abs 5 Satz 3). Eine fremde Prüfung enthebt
    nur zusammen mit dem rechtlichen Teil (Abs 7); liegt dieser länger als fünf Jahre zurück und fehlt ein solcher Kurs, ist
    das Ergebnis `offen`: Der Text sagt nicht, ob Abs 5 Satz 3 dafür gilt. **Lesart:** Fünf Jahre sind Kalenderjahre ab dem
    Tag (Klemmung am 29. Februar); am fünften Jahrestag liegt die Prüfung noch nicht „länger“ zurück.
    @key 20000850/p34/abs5
    @key 20000850/p34/abs6
    @key 20000850/p34/abs7 -/
def pruefungsnachweis (k : Kandidat) (antrag : Datum) : Wertung :=
  if k.berufsjaegerpruefung || k.forstpruefung then .ja
  else if (match k.aufsichtsjaegerpruefung with
      | none => false
      | some p => Datum.le p antrag && (Datum.le antrag (Datum.plusJahre p 5) || kursAktuell k.kurs antrag)) then .ja
  else match k.fremdePruefung, k.rechtlicherTeil with
    | true, some r =>
      if Datum.lt antrag r then .nein
      else if Datum.le antrag (Datum.plusJahre r 5) || kursAktuell k.kurs antrag then .ja
      else .offen
    | _, _ => .nein

/-- § 34 Abs 4 bis 7: Darf die Person bestellt werden? Fehlt eine der Voraussetzungen dieses Gesetzes, `nein`; sonst
    bestimmen der Prüfungsnachweis und die nicht modellierten Voraussetzungen des StAOG das Ergebnis. `none` vor dem
    6. Februar 2024.
    @key 20000850/p34/abs4 -/
def bestellbar (k : Kandidat) (antrag : Datum) : Option Wertung :=
  if Datum.lt antrag giltAb then none
  else some (Wertung.und (Wertung.und (.ofBool (eignungAbs4 k)) (pruefungsnachweis k antrag)) k.staog)

/-- § 34 Abs 2 Satz 4: Kann die Eigentümerin, der Eigentümer, die Pächterin oder der Pächter selbst als Jagdaufsichtsorgan
    bestellt werden? Zusätzlich zu den Voraussetzungen (`voraussetzungen`, siehe `bestellbar`) dürfen keine Bedenken obwalten.
    `none` vor dem 6. Februar 2024.
    @key 20000850/p34/abs2/satz4 -/
def selbstbestellungMoeglich (keineBedenken voraussetzungen : Wertung) (tag : Datum) : Option Wertung :=
  if Datum.lt tag giltAb then none else some (Wertung.und keineBedenken voraussetzungen)

example : selbstbestellungMoeglich .nein .ja ⟨2026, 1, 1⟩ = some .nein ∧
    selbstbestellungMoeglich .offen .ja ⟨2026, 1, 1⟩ = some .offen := by decide

/-- § 34 Abs 2 Satz 5: Sind für ein Jagdgebiet von `hektar` Hektar tunlichst Berufsjäger heranzuziehen? Die Grenze ist „über
    2.500 Hektar“; darunter verlangt der Text nichts. `none` vor dem 6. Februar 2024.
    @key 20000850/p34/abs2/satz5 -/
def berufsjaegerTunlichst (hektar : Nat) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb then none else some (decide (2500 < hektar))

/-- § 34 Abs 2 Satz 3: Ist eine Bestellung bis zum Tag `bis` für die Pachtperiode zulässig, die am Tag `periodenende` endet?
    Längstens für die Dauer der Periode.
    @key 20000850/p34/abs2/satz3 -/
def bestellungsdauerZulaessig (bis periodenende tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb then none else some (Datum.le bis periodenende)

/-- § 34 Abs 9: Hat die Behörde ersatzweise zu bestellen? Die Frist von einem Monat läuft ab der Aufforderung; `namhaft` ist
    der Tag der Namhaftmachung. **Lesart:** Die Monatsfrist endet mit dem Tag, der durch seine Zahl dem Tag der Aufforderung
    entspricht, ein freier letzter Tag rückt auf den nächsten Werktag (§§ 32 Abs 2 und 33 Abs 2 AVG). Vor Ablauf der Frist
    `nein`. Wer erst nach Ablauf, aber bis zum Tag `tag` namhaft macht, bevor die Behörde bestellt hat: offen, der Text sagt
    nur, dass die Ersatzbestellung mit der Bestellung des Namhaftgemachten endet. `none` vor dem 6. Februar 2024.
    @key 20000850/p34/abs9/satz1
    @key 20000850/p34/abs9/satz4 -/
def ersatzbestellung (aufforderung : Datum) (namhaft : Option Datum) (tag : Datum) : Option Wertung :=
  if Datum.lt tag giltAb then none
  else
    let ende := fristendeAvg33 (Datum.plusMonate aufforderung 1)
    some (if !Datum.lt ende tag then .nein
      else match namhaft with
       | none => .ja
       | some n => if Datum.le n ende then .nein else if Datum.le n tag then .offen else .ja)

/-- § 34 Abs 11: Ist die Bestellung am Tag `tag` wegen fehlender Kursbestätigung erloschen? Die Frist läuft ab dem Tag der
    letzten Bestätigung oder, ohne eine solche, ab der Bestellung (`beginn`). **Lesart:** Spätestens am fünften Jahrestag ist die
    nächste Bestätigung vorzulegen; am Tag danach ist die Bestellung erloschen. Ob ein freier Jahrestag nach § 33 Abs 2 AVG auf den
    nächsten Werktag rückt, sagt „längstens alle fünf Jahre“ nicht: Zwischen dem Jahrestag und dem nächsten Werktag `offen`.
    **Annahme:** Ob der bestätigte Kurs selbst innerhalb der letzten fünf Jahre lag, ist keine Eingabe. Das
    Erlöschen selbst richtet sich nach § 8 Abs 1 Z 4 StAOG, der nicht gelesen ist.
    @key 20000850/p34/abs11 -/
def erloschen (beginn : Datum) (tag : Datum) : Option Wertung :=
  if Datum.lt tag giltAb then none else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre beginn 5) tag).nicht

/-- § 82f Abs 1: Ist eine vor dem 6. Februar 2015 vorgenommene Bestellung am Tag `tag` erloschen? Teilnahme am Kurs und
    Bescheinigung an die Behörde müssen innerhalb der fünf Jahre ab Inkrafttreten liegen (die Bescheinigung nicht vor der
    Teilnahme) (`bescheinigt` ist der Tag der Bescheinigung). `false` heißt nur ‚nicht nach § 82f erloschen‘; andere
    Erlöschensgründe (etwa das Ende der Pachtperiode nach der früheren Fassung) sind nicht geprüft.
    **Lesart:** Die Frist endet am 6. Februar 2020. `none` für Bestellungen ab dem 6. Februar 2015 (dafür gilt § 34) und für
    Tage vor dem 6. Februar 2015 (§ 82f galt noch nicht).
    @key 20000850/p82f/abs1 -/
def altbestellungErloschen (bestellung : Datum) (teilnahme bescheinigt : Option Datum) (tag : Datum) : Option Bool :=
  if Datum.le novelle2015 bestellung || Datum.lt tag novelle2015 then none
  else
    let ende := Datum.plusJahre novelle2015 5
    let rechtzeitig := (match teilnahme, bescheinigt with
      | some t, some b =>
        Datum.le novelle2015 t && Datum.le t b && Datum.le b ende && Datum.le t ende
      | _, _ => false)
    some (!rechtzeitig && Datum.lt ende tag)

/-- § 35 Abs 1 Z 3: Darf das Jagdschutzorgan festnehmen? Die Person muss auf frischer Tat beim Eingriff in fremdes Jagdrecht
    (§ 137 StGB) oder beim unbefugten Durchstreifen von Jagdgebieten (§ 52) betreten sein, und sie muss dem Organ unbekannt
    sein, sich nicht ausweisen und ihre Identität auch sonst nicht sofort feststellbar sein. `none` vor dem 6. Februar 2015. Verhältnismäßigkeit
    und Schonung sind nicht geprüft.
    @key 20000850/p35/abs1/z3 -/
def festnahmeZulaessig (aufFrischerTat bekannt weistAus sofortFeststellbar : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag novelle2015 then none
  else some (aufFrischerTat && !bekannt && !weistAus && !sofortFeststellbar)

/-- § 35 Abs 1 Z 4: Darf eine Person, die nach Z 3 festgenommen werden darf und durch Flucht entzieht, auch außerhalb des
    Aufsichtsgebiets verfolgt und festgenommen werden? Nur im Geltungsbereich des Gesetzes. `none` vor dem 6. Februar 2015. Verhältnismäßigkeit
    und Schonung sind nicht geprüft.
    @key 20000850/p35/abs1/z4 -/
def verfolgungFestnahmeZulaessig (nachZ3 entziehtDurchFlucht imGeltungsbereich : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag novelle2015 then none else some (nachZ3 && entziehtDurchFlucht && imGeltungsbereich)

/-- § 35 Abs 1 Z 5: Darf das Organ einer auf frischer Tat betretenen Person Sachen vorläufig abnehmen? Nur solche, die von der
    Tat herrühren oder zu ihrer Verübung bestimmt sind. `none` vor dem 6. Februar 2015.
    @key 20000850/p35/abs1/z5 -/
def abnahmeFrischeTat (aufFrischerTat ausTatOderBestimmt : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag novelle2015 then none else some (aufFrischerTat && ausTatOderBestimmt)

/-- § 35 Abs 1 Z 6: Darf das Organ auch ohne Betreten auf frischer Tat abnehmen? Die Person muss verdächtig erscheinen, im
    beaufsichtigten Jagdgebiet eine strafbare Handlung verübt zu haben, die Sachen müssen allem Anschein nach daher rühren oder
    dazu bestimmt sein, und die Mitnahme darf nicht gerechtfertigt werden. `none` vor dem 6. Februar 2015.
    @key 20000850/p35/abs1/z6 -/
def abnahmeVerdacht (verdaechtig anscheinendAusTat mitnahmeGerechtfertigt : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag novelle2015 then none else some (verdaechtig && anscheinendAusTat && !mitnahmeGerechtfertigt)

/-- Flucht über das Aufsichtsgebiet hinaus und die beiden Abnahmen. -/
example : verfolgungFestnahmeZulaessig true true false ⟨2026, 1, 1⟩ = some false ∧
    abnahmeFrischeTat true true ⟨2026, 1, 1⟩ = some true ∧ abnahmeVerdacht true true true ⟨2026, 1, 1⟩ = some false ∧
    abnahmeVerdacht true true false ⟨2026, 1, 1⟩ = some true := by decide

/-- § 35 Abs 1 Z 2: Darf das Organ Gepäck und Fahrzeuge durchsuchen? Bei Betreten auf frischer Tat einer nach diesem Gesetz
    strafbaren Handlung oder sonst bei dringendem Verdacht einer Verwaltungsübertretung nach diesem Gesetz. Verhältnismäßigkeit
    und Schonung sind nicht geprüft.
    @key 20000850/p35/abs1/z2 -/
def durchsuchungZulaessig (aufFrischerTat dringenderVerdacht : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag novelle2015 then none else some (aufFrischerTat || dringenderVerdacht)

/-- § 35 Abs 1 Z 1: Waffengebrauch nur bei unternommenem oder unmittelbar drohendem rechtswidrigem Angriff auf das Leben und
    nur, wenn er zur Abwehr notwendig ist. Ein Angriff nur auf Sachen genügt nicht (`aufLeben = false`). Verhältnismäßigkeit
    und Schonung sind nicht geprüft.
    @key 20000850/p35/abs1/z1 -/
def waffengebrauchZulaessig (angriffRechtswidrig angriffUnmittelbarOderUnternommen aufLeben notwendig : Bool) (tag : Datum) :
    Option Bool :=
  if Datum.lt tag novelle2015 then none
  else some (angriffRechtswidrig && angriffUnmittelbarOderUnternommen && aufLeben && notwendig)

/-- § 35 Abs 2: Ist eine festgenommene Person freizulassen oder eine Sache zurückzugeben? Wenn der Grund vor der Übergabe an
    die Behörde wegfällt.
    @key 20000850/p35/abs2/satz2
    @key 20000850/p35/abs2/satz3 -/
def freilassen (grundEntfallen schonUebergeben : Bool) : Bool := grundEntfallen && !schonUebergeben

/-- Was mit Wildbret und Trophäe geschieht. -/
inductive Verbleib where
  /-- Ausfolgung an den Jagdausübungsberechtigten. -/
  | ausfolgen
  /-- Die Trophäe ist nach § 78 für verfallen zu erklären; zum Wildbret sagt der Satz dann nichts. -/
  | trophaeVerfallen
  /-- Offen, was mit der Trophäe geschieht: Verschulden, aber § 78 Abs 1 nicht erfüllt, oder kein Verschulden, aber § 78 Abs 1 erfüllt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 35 Abs 2 letzte zwei Sätze: Ausfolgung nur, wenn den Jagdausübungsberechtigten an der Tat kein Verschulden trifft;
    „Ansonsten ist die Trophäe gemäß § 78 für verfallen zu erklären“. `nachParagraph78`: Ergebnis des § 78 Abs 1 samt § 17 VStG
    ohne diesen Fall (`Strafen.trophaeVerfaellt` mit `abgenommenOhneVerschulden := false`). **Lesart:** Fehlt es bei Verschulden,
    ist offen, ob der Verweis die Voraussetzungen verlangt oder nur die Art des Verfalls meint. Liegen sie ohne Verschulden des
    Berechtigten vor, stehen Ausfolgung (§ 35 Abs 2) und Verfall (§ 78 Abs 1) nebeneinander und das Gesetz nennt keinen Vorrang:
    ebenfalls `offen`, so wie `Strafen.trophaeVerfaellt`.
    @key 20000850/p35/abs2/satz5
    @key 20000850/p35/abs2/satz6 -/
def abgenommeneTrophaee (berechtigterVerschulden : Bool) (nachParagraph78 : Wertung) (tag : Datum) : Option Verbleib :=
  if Datum.lt tag novelle2015 then none
  else some (match berechtigterVerschulden, nachParagraph78 with
    | true, .ja => .trophaeVerfallen
    | false, .nein => .ausfolgen
    | _, _ => .offen)

/-! ## Sätze -/

/-- Am fünften Jahrestag genügt die Prüfung ohne Kurs, am Tag danach nicht. -/
theorem kurs_grenze :
    pruefungsnachweis ⟨true, false, false, some ⟨2021, 3, 1⟩, none, false, none, .ja⟩ ⟨2026, 3, 1⟩ = .ja ∧
    pruefungsnachweis ⟨true, false, false, some ⟨2021, 3, 1⟩, none, false, none, .ja⟩ ⟨2026, 3, 2⟩ = .nein ∧
    pruefungsnachweis ⟨true, false, false, some ⟨2021, 3, 1⟩, some ⟨2021, 3, 2⟩, false, none, .ja⟩ ⟨2026, 3, 2⟩ = .ja ∧
    pruefungsnachweis ⟨true, false, false, some ⟨2020, 1, 1⟩, some ⟨2021, 3, 1⟩, false, none, .ja⟩ ⟨2026, 3, 2⟩ = .nein := by
  decide +kernel

/-- Eine fremde Prüfung ohne den rechtlichen Teil genügt nicht; mit ihm bis zum fünften Jahrestag oder mit Kurs, sonst
    offen. -/
theorem fremde_pruefung :
    pruefungsnachweis ⟨true, false, false, none, none, true, none, .ja⟩ ⟨2026, 3, 1⟩ = .nein ∧
    pruefungsnachweis ⟨true, false, false, none, none, true, some ⟨2021, 3, 1⟩, .ja⟩ ⟨2026, 3, 1⟩ = .ja ∧
    pruefungsnachweis ⟨true, false, false, none, none, true, some ⟨1990, 3, 1⟩, .ja⟩ ⟨2026, 3, 1⟩ = .offen ∧
    pruefungsnachweis ⟨true, false, false, none, some ⟨2025, 1, 1⟩, true, some ⟨1990, 3, 1⟩, .ja⟩ ⟨2026, 3, 1⟩ = .ja := by
  decide +kernel

/-- Ohne Pächterfähigkeit und ohne Berufsjägerprüfung hilft auch eine Forstprüfung nicht; feststehend schlägt offen. -/
theorem ohne_eignung_nein_stmk_jagdschutz (k : Kandidat) (antrag : Datum) (h : eignungAbs4 k = false) (hz : Datum.lt antrag giltAb = false) :
    bestellbar k antrag = some .nein := by
  simp [bestellbar, hz, h, Wertung.und, Wertung.ofBool]

/-- Wer alle Voraussetzungen dieses Gesetzes erfüllt, bei dem bleibt genau das StAOG offen. -/
theorem staog_offen :
    bestellbar ⟨true, false, false, some ⟨2025, 5, 5⟩, none, false, none, .offen⟩ ⟨2026, 3, 1⟩ = some .offen ∧
    bestellbar ⟨true, false, false, some ⟨2025, 5, 5⟩, none, false, none, .ja⟩ ⟨2026, 3, 1⟩ = some .ja ∧
    bestellbar ⟨true, false, false, some ⟨2025, 5, 5⟩, none, false, none, .ja⟩ ⟨2024, 2, 5⟩ = none := by decide +kernel

/-- Die Berufsjägerempfehlung beginnt erst über 2 500 Hektar. -/
theorem berufsjaeger_grenze_stmk_jagd :
    berufsjaegerTunlichst 2500 ⟨2026, 1, 1⟩ = some false ∧ berufsjaegerTunlichst 2501 ⟨2026, 1, 1⟩ = some true ∧
    bestellungsdauerZulaessig ⟨2028, 3, 31⟩ ⟨2028, 3, 31⟩ ⟨2026, 1, 1⟩ = some true ∧
    bestellungsdauerZulaessig ⟨2028, 4, 1⟩ ⟨2028, 3, 31⟩ ⟨2026, 1, 1⟩ = some false := by decide +kernel

/-- Die Behörde bestellt erst nach Ablauf des Monats: Der 28. Februar 2026 ist ein Samstag, die Frist endet am Montag, dem
    2. März. Nicht, wenn rechtzeitig namhaft gemacht wurde. -/
theorem ersatzbestellung_grenze_stmk_jagd :
    ersatzbestellung ⟨2026, 1, 31⟩ none ⟨2026, 3, 2⟩ = some .nein ∧
    ersatzbestellung ⟨2026, 1, 31⟩ none ⟨2026, 3, 3⟩ = some .ja ∧
    ersatzbestellung ⟨2026, 1, 31⟩ (some ⟨2026, 3, 2⟩) ⟨2026, 3, 3⟩ = some .nein ∧
    ersatzbestellung ⟨2026, 1, 31⟩ (some ⟨2026, 3, 3⟩) ⟨2026, 3, 4⟩ = some .offen := by decide +kernel

/-- Die Bestellung erlischt nach dem fünften Jahrestag; fällt er auf einen freien Tag, steht es bis zum nächsten Werktag nicht fest (der
    7. März 2026 ist ein Samstag). -/
theorem erloschen_grenze :
    erloschen ⟨2024, 2, 29⟩ ⟨2029, 2, 28⟩ = some .nein ∧ erloschen ⟨2024, 2, 29⟩ ⟨2029, 3, 1⟩ = some .ja ∧
    erloschen ⟨2023, 2, 28⟩ ⟨2028, 2, 28⟩ = some .nein ∧ erloschen ⟨2021, 3, 7⟩ ⟨2026, 3, 7⟩ = some .nein ∧
    erloschen ⟨2021, 3, 7⟩ ⟨2026, 3, 9⟩ = some .offen ∧ erloschen ⟨2021, 3, 7⟩ ⟨2026, 3, 10⟩ = some .ja := by decide +kernel

/-- Ab dem ersten Tag der Fassung wird geantwortet, davor nicht. -/
example : erloschen ⟨2015, 1, 1⟩ ⟨2024, 2, 6⟩ = some .ja ∧ erloschen ⟨2015, 1, 1⟩ ⟨2024, 2, 5⟩ = none ∧
    abgenommeneTrophaee false .nein ⟨2015, 2, 6⟩ = some .ausfolgen ∧ abgenommeneTrophaee false .nein ⟨2015, 2, 5⟩ = none := by
  decide +kernel

/-- Alte Bestellungen: Ohne Kurs und Bescheinigung bis 6. Februar 2020 erloschen; wer beides rechtzeitig hat, bleibt bestellt;
    eine verspätete Bescheinigung rettet nicht. -/
theorem altbestellung_grenze :
    altbestellungErloschen ⟨2014, 5, 1⟩ none none ⟨2020, 2, 6⟩ = some false ∧
    altbestellungErloschen ⟨2014, 5, 1⟩ none none ⟨2020, 2, 7⟩ = some true ∧
    altbestellungErloschen ⟨2014, 5, 1⟩ (some ⟨2019, 9, 9⟩) (some ⟨2020, 2, 6⟩) ⟨2026, 1, 1⟩ = some false ∧
    altbestellungErloschen ⟨2014, 5, 1⟩ (some ⟨2019, 9, 9⟩) (some ⟨2020, 2, 7⟩) ⟨2026, 1, 1⟩ = some true ∧
    altbestellungErloschen ⟨2014, 5, 1⟩ (some ⟨2015, 2, 6⟩) (some ⟨2015, 2, 6⟩) ⟨2026, 1, 1⟩ = some false ∧
    altbestellungErloschen ⟨2014, 5, 1⟩ (some ⟨2015, 2, 5⟩) (some ⟨2015, 3, 1⟩) ⟨2026, 1, 1⟩ = some true ∧
    altbestellungErloschen ⟨2015, 2, 6⟩ none none ⟨2026, 1, 1⟩ = none ∧
    altbestellungErloschen ⟨2014, 5, 1⟩ none none ⟨2014, 6, 1⟩ = none := by decide +kernel

/-- Wer dem Organ bekannt ist, sich ausweist oder sofort feststellbar ist, darf nicht festgenommen werden. -/
theorem festnahme_identitaet (tat bekannt weist fest : Bool) (tag : Datum) (h : Datum.lt tag novelle2015 = false)
    (hz : festnahmeZulaessig tat bekannt weist fest tag = some true) :
    tat = true ∧ bekannt = false ∧ weist = false ∧ fest = false := by
  simp [festnahmeZulaessig, h, Bool.and_eq_true] at hz
  obtain ⟨⟨⟨a, b⟩, c⟩, d⟩ := hz
  exact ⟨a, by simpa using b, by simpa using c, by simpa using d⟩

/-- Waffengebrauch nur, wenn alle vier Merkmale vorliegen; ein Angriff auf Sachen genügt nicht. -/
theorem waffengebrauch_beispiele_stmk_jagd :
    waffengebrauchZulaessig true true true true ⟨2026, 1, 1⟩ = some true ∧
    waffengebrauchZulaessig true true false true ⟨2026, 1, 1⟩ = some false ∧
    waffengebrauchZulaessig true true true false ⟨2026, 1, 1⟩ = some false ∧
    waffengebrauchZulaessig false true true true ⟨2026, 1, 1⟩ = some false := by decide +kernel

example : durchsuchungZulaessig false true ⟨2026, 1, 1⟩ = some true := by decide +kernel
example : durchsuchungZulaessig false false ⟨2026, 1, 1⟩ = some false := by decide +kernel
example : durchsuchungZulaessig true false ⟨2015, 2, 5⟩ = none := by decide +kernel
example : freilassen true false = true ∧ freilassen true true = false ∧ freilassen false false = false := by decide
example : abgenommeneTrophaee false .nein ⟨2026, 1, 1⟩ = some .ausfolgen ∧
    abgenommeneTrophaee true .ja ⟨2026, 1, 1⟩ = some .trophaeVerfallen ∧
    abgenommeneTrophaee true .nein ⟨2026, 1, 1⟩ = some .offen ∧ abgenommeneTrophaee false .ja ⟨2026, 1, 1⟩ = some .offen ∧
    abgenommeneTrophaee false .offen ⟨2026, 1, 1⟩ = some .offen ∧ abgenommeneTrophaee true .offen ⟨2026, 1, 1⟩ = some .offen := by
  decide +kernel
example : festnahmeZulaessig true false false false ⟨2026, 1, 1⟩ = some true := by decide +kernel

end AustrianLawLean.StmkJagdG.Jagdschutz
