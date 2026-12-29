import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Meldefrist

/-!
# Kärntner Kinder- und Jugendhilfegesetz (K-KJHG): Pflegekinder und private Pflege (§§ 24, 27 bis 29)

Fassung: RIS, abgerufen am 28. Dezember 2026. § 24: LKT40008910, § 27: LKT40008913, § 28: LKT40008914, § 29:
LKT40008915; alle ab 31. 12. 2013, der Abruf zum 1. 1. 2014 gibt dieselben Dokumentnummern. § 4: LKT40008890.
Gesetzesnummer 20000255. Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 24 (Wortlaut):
„2. Abschnitt Pflegeverhältnisse § 24 Pflegekinder und Pflegepersonen (1) Pflegekinder sind Kinder und Jugendliche, die
von anderen als den Eltern oder sonstigen mit der Pflege und Erziehung betrauten Personen nicht nur vorübergehend
gepflegt und erzogen werden. (2) Kinder und Jugendliche, die von nahen Angehörigen nicht nur vorübergehend gepflegt
und erzogen werden, gelten nur als Pflegekinder, wenn dies im Rahmen der vollen Erziehung geschieht. (3)
Pflegepersonen sind Personen, die Pflegekinder im Sinne der Abs. 1 und 2 pflegen und erziehen.“

§ 27 (Wortlaut):
„§ 27 Private Pflegeverhältnisse (1) Die nicht nur vorübergehende Pflege und Erziehung von Pflegekindern bis zur
Vollendung des 14. Lebensjahres bedarf einer Bewilligung. Die Bewilligung ist auf Antrag von der
Bezirksverwaltungsbehörde mit Bescheid für ein bestimmtes Pflegeverhältnis zu erteilen. (2) Bei der Bewilligung ist zu
prüfen, ob die Pflegepersonen eine förderliche Pflege und Erziehung der anvertrauten Pflegekinder gewährleisten
können. Dabei sind insbesondere die geistige und körperliche Gesundheit, die Erziehungseinstellung, die
Erziehungsfähigkeit, das Alter und die Zuverlässigkeit der Pflegepersonen sowie die Belastbarkeit des Familiensystems
in Betracht zu ziehen. (3) Soweit für die Gewährleistung des Wohles des Kindes erforderlich, sind in der Bewilligung
die erforderlichen Auflagen, Bedingungen und Befristungen vorzusehen. (4) Die Pflegebewilligung ist zu versagen, wenn
die Voraussetzungen nach Abs. 2 nicht vorliegen, insbesondere wenn 1. ein Bewilligungswerber oder eine mit diesem in
Wohngemeinschaft lebende Person a) an einer ansteckenden oder schweren chronischen oder psychischen Krankheit leidet
oder süchtig ist; oder b) wegen einer Straftat rechtskräftig verurteilt wurde, die eine Gefährdung des Kindeswohles
vermuten lässt, und die noch nicht getilgt ist; als strafrechtliche Verurteilung, die eine Gefährdung des Kindeswohles
vermuten lässt, gilt jedenfalls eine Verurteilung wegen der Begehung einer strafbaren Handlung gegen die sexuelle
Integrität und Selbstbestimmung gemäß dem 10. Abschnitt des Strafgesetzbuches (§§ 201 bis 220a StGB); oder c) gegen
den Bewilligungswerber oder eine mit diesem in Wohngemeinschaft lebende Person eine Wegweisung oder ein
Betretungsverbot wegen häuslicher Gewalt gemäß § 38a des Sicherheitspolizeigesetzes ausgesprochen wurde; 2.
Betreuungsdefizite bei den mit dem Bewilligungswerber in Wohngemeinschaft lebenden Kindern oder bei leiblichen Kindern
oder Wahl- oder Stiefkindern des Bewilligungswerbers oder einer mit ihm in Wohngemeinschaft lebenden Person vorliegen;
3. geeignete Räumlichkeiten nicht zur Verfügung stehen. (5) Im Verfahren über die Pflegebewilligung haben die
Pflegepersonen und die Erziehungsberechtigten Parteistellung. Pflegekinder sind zu hören. Bei einem Pflegekind unter
zehn Jahren darf von einer Anhörung abgesehen werden, wenn durch die Befragung sein Wohl gefährdet wäre oder wegen
seines Alters oder seiner Entwicklung eine Meinungsäußerung nicht zu erwarten wäre. (6) Die Übernahme des Pflegekindes
gemäß der Bewilligung nach Abs. 1 ist der Bezirksverwaltungsbehörde unverzüglich anzuzeigen. (7) Die Pflegebewilligung
ist zu entziehen, wenn die Voraussetzungen gemäß Abs. 2 nicht mehr vorliegen, jedenfalls in den Fällen gemäß Abs. 4,
dies das Wohl des Pflegekindes erfordert, oder die Pflegepersonen die Pflegeaufsicht wiederholt verweigern. Abs. 5
gilt sinngemäß.“

§ 28 (Wortlaut):
„§ 28 Ausnahmen Keiner Pflegebewilligung bedarf die Übernahme eines Pflegekindes 1. für die vorübergehende Dauer oder
einen Teil des Tages, wenn die Pflege und Erziehung nicht gewerbsmäßig oder nicht regelmäßig gewährt wird; 2. im Falle
der Unterbringung bei einem Lehrberechtigten; 3. wenn das Gericht den Pflegepersonen das Erziehungsrecht übertragen
hat; 4. für einen Teil des Tages oder aus Anlass eines auswärtigen Schulbesuches.“

§ 29 (Wortlaut):
„§ 29 Vorläufige Übernahme (1) Personen dürfen Kinder bis zur Vollendung des 14. Lebensjahres als Pflegekinder ohne
Pflegebewilligung vorläufig übernehmen, wenn es das Kindeswohl dringend erfordert. (2) Personen nach Abs. 1 haben
ehestmöglich, spätestens acht Tage nach der Übernahme des Kindes einen Antrag auf Erteilung der Pflegebewilligung
gemäß § 27 einzubringen. (3) Wird der Antrag nach Abs. 2 nicht zeitgerecht eingebracht oder die Pflegebewilligung
versagt, hat die Bezirksverwaltungsbehörde unverzüglich geeignete Maßnahmen zu treffen oder bei Gefahr in Verzug die
anderwärtige Unterbringung des Kindes zu veranlassen.“

§ 4 K-KJHG (Auszug): „Kinder und Jugendliche: Personen bis zur Vollendung des 18. Lebensjahres;“ und „nahe Angehörige: bis
zum dritten Grad Verwandte oder Verschwägerte, Ehepartner, Lebensgefährten oder eingetragene Partner von Elternteilen.“

## Lesarten

* **Alter.** Ein Lebensjahr ist mit dem Anfang des Geburtstags vollendet (§ 903 Satz 1 ABGB, `vollendetAmAnfang`).
* **§ 28 Z 1** verlangt vorübergehende Dauer oder einen Teil des Tages und dass die Pflege „nicht gewerbsmäßig oder nicht
  regelmäßig“ gewährt wird. Modelliert ist der Wortlaut: Es genügt, dass eines der beiden fehlt. Die Lesart ‚weder gewerbsmäßig
  noch regelmäßig‘ wäre enger (`z1_wortlaut_statt_weder_noch`).
* **§ 29 Abs 1** („dürfen … ohne Pflegebewilligung vorläufig übernehmen, wenn es das Kindeswohl dringend erfordert“): Ohne
  dringendes Erfordernis bleibt es beim Bewilligungserfordernis des § 27 Abs 1.
* **Acht-Tage-Frist (§ 29 Abs 2).** Der Tag der Übernahme zählt nicht mit. Ob die Frist eine verfahrensrechtliche ist (§ 33
  Abs 2 AVG: auch Karfreitag und 24. Dezember verschieben) oder eine materiellrechtliche (Art 5 EuFrÜb: nur Samstag, Sonntag
  und Feiertag), sagt der Text nicht; zwischen beiden Enden gibt das Modell `offen`. „ehestmöglich, spätestens acht Tage“:
  Auch innerhalb der acht Tage muss der Antrag so früh wie möglich gestellt werden; das ist die Eingabe `ehestmoeglich`.
* **„Vorübergehend“** (§ 24 Abs 1, § 28 Z 1) ist eine Eingabe, für beide Bestimmungen dieselbe.
* **Krisenpflegeplatz** (§ 30) braucht eine eigene Bewilligung der Landesregierung; ob daneben § 27 gilt, gibt das Modell als
  `offen`.

## Rechtsprechung

Abgefragt am 28. 12. 2026: `ris.py judikatur "KJHG Krnt" --gericht Lvwg` (4 Treffer), `--gericht Vwgh` (0 Treffer),
`ris.py judikatur --suchworte "Pflegebewilligung" --gericht Vwgh|Lvwg|Vfgh`. Zu §§ 24 und 28 bis 29 in der geltenden Fassung
kein Treffer.

* **LVwG Kärnten KUVS-2571-2572/2/2013, 15. 1. 2014** (Normen: § 27 K-KJHG, § 15 Abs 6 JWG): Beschluss, mit dem ein
  Widerrufsbescheid aufgehoben und zur neuen Entscheidung zurückverwiesen wurde; nur der Anfang gelesen.
* **VwGH 2001/11/0377, 26. 11. 2002** (zum früheren Kärntner Jugendwohlfahrtsgesetz, § 15 Abs 6): Maßgebend für den Widerruf
  ist allein das Kindeswohl; schwere Verfehlungen müssen nicht nachgewiesen werden. Ein Rechtssatz zum aufgehobenen Gesetz,
  hier nicht angewandt.
* **VwGH 2000/11/0207, 30. 9. 2002** (zum NÖ JWG 1991): Widerruf als »ultima ratio«; anderes Gesetz, nicht angewandt.

## Geltungsbeginn

Das K-KJHG trat am 31. 12. 2013 in Kraft (§ 69 Abs 1). Vor diesem Tag geben die Funktionen, die nach dem Tag fragen, `none` (`anhoerungNoetig` prüft ihn nicht); das frühere Kärntner
Jugendwohlfahrtsgesetz ist nicht modelliert. Nach § 69 Abs 8 gelten alte Pflegebewilligungen als Bewilligungen nach § 27.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 28 Z 4 nimmt jede Übernahme „für einen Teil des Tages“ aus; damit ändert der zweite Teil der Z 1 (nicht gewerbsmäßig oder
  nicht regelmäßig) für Teilzeitpflege nichts (`teil_des_tages_immer_ausgenommen`).
* § 27 Abs 7 reiht „jedenfalls in den Fällen gemäß Abs. 4, dies das Wohl des Pflegekindes erfordert“; das Modell liest die
  Aufzählung als selbständige Entziehungsgründe. Die Gegenlesart (Fälle des Abs 4 nur, wenn das Wohl es erfordert) ergäbe
  dort „nein“, wo das Modell bei einer Wegweisung ohne Erfordernis des Kindeswohls „ja“ gibt (`entziehung_bei_wegweisung`);
  für „jedenfalls“ spricht, dass Abs 4 Fälle nennt, in denen die Voraussetzungen des Abs 2 fehlen.

## Befunde

* **Ein Ausschlussgrund entscheidet auch bei offener Eignung** (`kkjhg_ausschluss_schlaegt_offen`).
* **Nahe Angehörige ohne volle Erziehung sind keine Pflegeeltern** und brauchen keine Bewilligung (`angehoerige_ohne_bewilligung`).
* **Teil des Tages** ist nach § 28 Z 4 immer ausgenommen (`teil_des_tages_immer_ausgenommen`).

## Nicht modelliert

* Ob eine Person „nicht nur vorübergehend“ pflegt, ob ein Ausschlussgrund vorliegt und ob die Eignung besteht: Eingaben.
* @nicht-modelliert 20000255/p27/abs3: Auflagen, Bedingungen und Befristungen ohne Maß.
* § 27 Abs 3 (Auflagen), § 29 Abs 3 (Maßnahmen der Behörde), §§ 25, 26, 30 bis 35.
* Die Tilgung (Tilgungsgesetz) wird nicht berechnet; `getilgt` ist eine Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 27 bis 29 K-KJHG | `kkjhg_ausschluss_schlaegt_offen`, `teil_des_tages_immer_ausgenommen`, `frist_ueber_weihnachten`

namespace AustrianLawLean.KKJHG.Pflege

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Fristende

/-- § 69 Abs 1: Inkrafttreten des K-KJHG. -/
def giltAb : Datum := ⟨2013, 12, 31⟩

/-- Die Betreuung eines Kindes durch andere Personen. -/
structure Betreuung where
  geburt : Datum
  /-- § 24 Abs 1: Die Betreuenden sind die Eltern oder sonst mit Pflege und Erziehung betraut. -/
  elternOderBetraute : Bool
  /-- § 24 Abs 1: „nicht nur vorübergehend“. -/
  nichtNurVoruebergehend : Wertung
  /-- § 4 Z 6: Die Betreuenden sind nahe Angehörige. -/
  naheAngehoerige : Bool
  /-- § 45: Die Betreuung geschieht im Rahmen der vollen Erziehung. -/
  volleErziehung : Bool
  /-- § 30: Übernahme auf einen bewilligten Krisenpflegeplatz. -/
  krisenpflegeplatz : Bool

/-- § 24 Abs 1 und 2: Ist das Kind am Tag `tag` ein Pflegekind? -/
def pflegekind (b : Betreuung) (tag : Datum) : Option Wertung :=
  if tag.lt giltAb then none
  else some
    (und (ofBool (!b.elternOderBetraute && !vollendetAmAnfang b.geburt tag 18
        && (!b.naheAngehoerige || b.volleErziehung))) b.nichtNurVoruebergehend)

/-- Die Umstände der Ausnahmen des § 28. -/
structure Ausnahme where
  /-- Z 1 und 4: für einen Teil des Tages. -/
  teilDesTages : Bool
  gewerbsmaessig : Bool
  regelmaessig : Bool
  /-- Z 2: Unterbringung bei einem Lehrberechtigten. -/
  lehrberechtigter : Bool
  /-- Z 3: Das Gericht hat den Pflegepersonen das Erziehungsrecht übertragen. -/
  gerichtlicheUebertragung : Bool
  /-- Z 4: aus Anlass eines auswärtigen Schulbesuches. -/
  auswaertigerSchulbesuch : Bool

/-- § 28 Z 1: vorübergehend oder Teil des Tages, und nicht gewerbsmäßig oder nicht regelmäßig. -/
def ausnahmeZ1 (a : Ausnahme) (voruebergehend : Wertung) : Wertung :=
  und (oder voruebergehend (ofBool a.teilDesTages)) (ofBool (!a.gewerbsmaessig || !a.regelmaessig))

/-- § 28: Braucht die Übernahme aus einem der vier Gründe keine Bewilligung? -/
def ausgenommen (a : Ausnahme) (voruebergehend : Wertung) : Wertung :=
  oder (ausnahmeZ1 a voruebergehend)
    (ofBool (a.lehrberechtigter || a.gerichtlicheUebertragung || a.teilDesTages || a.auswaertigerSchulbesuch))

/-- § 27 Abs 1: Braucht die private Pflege eine Bewilligung? Nur für Pflegekinder bis 14 außerhalb der vollen Erziehung,
die nicht unter § 28 fallen.
@key 20000255/p27/abs1 -/
def bewilligungErforderlich (b : Betreuung) (a : Ausnahme) (tag : Datum) : Option Wertung :=
  (pflegekind b tag).map fun p =>
    und (und p (ofBool (!b.volleErziehung && !vollendetAmAnfang b.geburt tag 14)))
      (und (nicht (ausgenommen a (nicht b.nichtNurVoruebergehend))) (if b.krisenpflegeplatz then .offen else .ja))

/-- § 29 Abs 1: Darf ein Kind bis 14 ohne Bewilligung vorläufig als Pflegekind übernommen werden? `.nein` heißt nur, dass § 29 es
nicht erlaubt; ob überhaupt eine Bewilligung nötig ist, sagen §§ 27 und 28. `none` vor dem Inkrafttreten, für Kinder ab 14
und wo keine Bewilligung in Frage steht: bei den Eltern oder Betrauten, bei nahen Angehörigen außerhalb der vollen Erziehung
(keine Pflegekinder, § 24) und in der vollen Erziehung. -/
def vorlaeufigErlaubt (b : Betreuung) (tag : Datum) (dringend : Wertung) : Option Wertung :=
  if tag.lt giltAb || vollendetAmAnfang b.geburt tag 14 || b.elternOderBetraute || b.naheAngehoerige || b.volleErziehung then none
  else some dringend

/-- **§ 27 Abs 6:** Die Übernahme des Pflegekindes gemäß der Bewilligung ist der Bezirksverwaltungsbehörde unverzüglich anzuzeigen.
`none` vor dem Inkrafttreten und ohne Übernahme auf Grund einer Bewilligung nach Abs 1.
@key 20000255/p27/abs6 -/
def uebernahmeAnzeige (aufBewilligung : Bool) (tag : Datum) : Option Meldefrist :=
  if tag.lt giltAb || !aufBewilligung then none else some .unverzueglich

/-- § 29 Abs 2: Das Ende der Acht-Tage-Frist für den Antrag, offen zwischen § 33 Abs 2 AVG und Art 5 EuFrÜb. -/
def antragsFristEnde (uebernahme : Datum) : Option Ende :=
  if uebernahme.lt giltAb then none
  else some (endeAvgOderArt5 (uebernahme.plusTage 8))

/-- § 29 Abs 2: Ist der Antrag am Tag `antrag` rechtzeitig („ehestmöglich, spätestens acht Tage“)? Berührt die Frist das Frühjahr 2020
(Übernahme von 14. 3. bis 30. 4. 2020), ist ein sonst verspäteter Antrag bis 11. 5. 2020 `offen`: Ob die Unterbrechung nach dem
COVID-19-VwBG (§§ 1, 2) diese Frist erfasst, ist nicht entschieden. -/
def antragRechtzeitig (uebernahme antrag : Datum) (ehestmoeglich : Wertung) : Option Wertung :=
  if antrag.lt giltAb then none
  else (antragsFristEnde uebernahme).map fun ende =>
    let w := und ehestmoeglich (ende.rechtzeitig antrag.toTag)
    if w == .nein && Datum.le ⟨2020, 3, 14⟩ uebernahme && Datum.le uebernahme ⟨2020, 4, 30⟩ && Datum.le antrag ⟨2020, 5, 11⟩ then .offen
    else w

/-- Die Versagungsgründe des § 27 Abs 4; „Person“ ist ein Bewilligungswerber oder eine in Wohngemeinschaft lebende Person. -/
structure Gruende where
  /-- Z 1 lit a: ansteckende oder schwere chronische oder psychische Krankheit oder Sucht. -/
  krankheitOderSucht : Wertung
  /-- Z 1 lit b: rechtskräftige Verurteilung, die eine Gefährdung des Kindeswohles vermuten lässt. -/
  verurteiltMitVermutung : Wertung
  /-- Z 1 lit b Halbsatz 2: Verurteilung wegen §§ 201 bis 220a StGB („jedenfalls“). -/
  sexualdelikt : Bool
  /-- Z 1 lit b: Die Verurteilung ist getilgt. -/
  getilgt : Bool
  /-- Z 1 lit c: Wegweisung oder Betretungsverbot nach § 38a SPG. -/
  wegweisung : Bool
  /-- Z 2: Betreuungsdefizite bei den Kindern. -/
  betreuungsdefizite : Wertung
  /-- Z 3: Geeignete Räumlichkeiten stehen nicht zur Verfügung. -/
  keineRaeume : Wertung

/-- § 27 Abs 4: Liegt ein Versagungsgrund vor?
@key 20000255/p27/abs4 -/
def versagungsgrund (g : Gruende) : Wertung :=
  oder g.krankheitOderSucht
    (oder (und (oder g.verurteiltMitVermutung (ofBool g.sexualdelikt)) (ofBool (!g.getilgt)))
      (oder (ofBool g.wegweisung) (oder g.betreuungsdefizite g.keineRaeume)))

/-- § 27 Abs 1, 2 und 4: Ist die Bewilligung zu erteilen? `eignung` ist die Prüfung nach Abs 2.
@key 20000255/p27/abs2 -/
def bewilligungZuErteilen (eignung : Wertung) (g : Gruende) (tag : Datum) : Option Wertung :=
  if tag.lt giltAb then none else some (und eignung (nicht (versagungsgrund g)))

/-- § 27 Abs 5: Muss das Pflegekind angehört werden? Unter 10 darf davon abgesehen werden, wenn das Wohl gefährdet wäre oder
keine Äußerung zu erwarten ist.
@key 20000255/p27/abs5 -/
def anhoerungNoetig (geburt tag : Datum) (wohlGefaehrdet keineAeusserung : Wertung) : Wertung :=
  if vollendetAmAnfang geburt tag 10 then .ja else nicht (oder wohlGefaehrdet keineAeusserung)

/-- § 27 Abs 7: Ist die Bewilligung zu entziehen?
@key 20000255/p27/abs7 -/
def zuEntziehen (eignung : Wertung) (g : Gruende) (kindeswohlVerlangt aufsichtWiederholtVerweigert : Wertung)
    (tag : Datum) : Option Wertung :=
  if tag.lt giltAb then none
  else some (oder (nicht eignung) (oder (versagungsgrund g) (oder kindeswohlVerlangt aufsichtWiederholtVerweigert)))

/-- Ein Versagungsgrund, der feststeht, schließt die Bewilligung aus, auch wenn die Eignung offen ist. -/
theorem kkjhg_ausschluss_schlaegt_offen (e : Wertung) (g : Gruende) (tag : Datum) (h : tag.lt giltAb = false)
    (hg : versagungsgrund g = .ja) : bewilligungZuErteilen e g tag = some .nein := by
  simp [bewilligungZuErteilen, h, hg, nicht]
  cases e <;> rfl

/-- Teil des Tages: immer ausgenommen (Z 4), gleichgültig ob gewerbsmäßig und regelmäßig. -/
theorem teil_des_tages_immer_ausgenommen (a : Ausnahme) (v : Wertung) (h : a.teilDesTages = true) :
    ausgenommen a v = .ja := by
  simp [ausgenommen, h, ofBool]
  cases ausnahmeZ1 a v <;> rfl

/-- Nahe Angehörige außerhalb der vollen Erziehung brauchen keine Bewilligung. -/
theorem angehoerige_ohne_bewilligung (b : Betreuung) (a : Ausnahme) (tag : Datum) (w : Wertung)
    (hn : b.naheAngehoerige = true) (hv : b.volleErziehung = false)
    (h : bewilligungErforderlich b a tag = some w) : w = .nein := by
  unfold bewilligungErforderlich at h
  obtain ⟨p, hp, rfl⟩ := Option.map_eq_some_iff.mp h
  have hp' : p = .nein := by
    unfold pflegekind at hp
    split at hp
    · simp at hp
    · simp only [hn, hv, Bool.not_true, Bool.false_or, Bool.and_false, Option.some.injEq] at hp
      subst hp
      cases b.nichtNurVoruebergehend <;> rfl
  subst hp'
  generalize ausgenommen a (nicht b.nichtNurVoruebergehend) = x
  generalize (!b.volleErziehung && !vollendetAmAnfang b.geburt tag 14) = y
  cases x <;> cases y <;> cases b.krisenpflegeplatz <;> rfl

/-- Versagungsfrei und geeignet: zu erteilen. -/
theorem geeignet_ohne_grund (g : Gruende) (tag : Datum) (h : tag.lt giltAb = false) (hg : versagungsgrund g = .nein) :
    bewilligungZuErteilen .ja g tag = some .ja := by
  simp [bewilligungZuErteilen, h, hg, nicht, und]

/-! ## Beispiele -/

/-- Muster: ein Versagungsgrund liegt nicht vor. -/
def musterGruende : Gruende :=
  { krankheitOderSucht := .nein, verurteiltMitVermutung := .nein, sexualdelikt := false, getilgt := false,
    wegweisung := false, betreuungsdefizite := .nein, keineRaeume := .nein }

/-- Muster: Kind, geboren am 1. 3. 2019, bei Bekannten auf Dauer. -/
def musterBetreuung : Betreuung :=
  { geburt := ⟨2019, 3, 1⟩, elternOderBetraute := false, nichtNurVoruebergehend := .ja, naheAngehoerige := false,
    volleErziehung := false, krisenpflegeplatz := false }

/-- Muster: keine Ausnahme des § 28. -/
def musterAusnahme : Ausnahme :=
  { teilDesTages := false, gewerbsmaessig := false, regelmaessig := true,
    lehrberechtigter := false, gerichtlicheUebertragung := false, auswaertigerSchulbesuch := false }

example : bewilligungErforderlich musterBetreuung musterAusnahme ⟨2027, 1, 4⟩ = some .ja := by decide +kernel
example : bewilligungErforderlich { musterBetreuung with naheAngehoerige := true } musterAusnahme ⟨2027, 1, 4⟩
    = some .nein := by decide +kernel
example : (.nein : Wertung) = .nein :=
  angehoerige_ohne_bewilligung { musterBetreuung with naheAngehoerige := true } musterAusnahme ⟨2027, 1, 4⟩ .nein rfl rfl
    (by decide +kernel)
/- Am 14. Geburtstag endet die Bewilligungspflicht, am Tag davor besteht sie noch. -/
example : bewilligungErforderlich musterBetreuung musterAusnahme ⟨2033, 2, 28⟩ = some .ja := by decide +kernel
example : bewilligungErforderlich musterBetreuung musterAusnahme ⟨2033, 3, 1⟩ = some .nein := by decide +kernel
example : pflegekind musterBetreuung ⟨2037, 3, 1⟩ = some .nein := by decide +kernel
example : pflegekind musterBetreuung ⟨2037, 2, 28⟩ = some .ja := by decide +kernel
example : pflegekind musterBetreuung ⟨2013, 12, 30⟩ = none := by decide +kernel
example : pflegekind musterBetreuung ⟨2013, 12, 31⟩ = some .ja := by decide +kernel
example : pflegekind { musterBetreuung with naheAngehoerige := true, volleErziehung := true } ⟨2027, 1, 4⟩ = some .ja := by
  decide +kernel

/-- Z 1 folgt dem Wortlaut („nicht gewerbsmäßig oder nicht regelmäßig“): regelmäßig, aber unentgeltlich genügt. -/
theorem z1_wortlaut_statt_weder_noch :
    ausnahmeZ1 musterAusnahme .ja = .ja
      ∧ ausnahmeZ1 { musterAusnahme with gewerbsmaessig := true } .ja = .nein := by decide
example : ausgenommen { musterAusnahme with teilDesTages := true, gewerbsmaessig := true } .nein = .ja :=
  teil_des_tages_immer_ausgenommen _ _ rfl
example : ausgenommen { musterAusnahme with lehrberechtigter := true } .nein = .ja := by decide
example : ausgenommen { musterAusnahme with gerichtlicheUebertragung := true } .nein = .ja := by decide
example : ausgenommen { musterAusnahme with auswaertigerSchulbesuch := true } .nein = .ja := by decide
example : ausgenommen musterAusnahme .nein = .nein := by decide
example : bewilligungErforderlich { musterBetreuung with krisenpflegeplatz := true } musterAusnahme ⟨2027, 1, 4⟩
    = some .offen := by decide +kernel

example : bewilligungZuErteilen .offen { musterGruende with wegweisung := true } ⟨2027, 1, 4⟩ = some .nein :=
  kkjhg_ausschluss_schlaegt_offen _ _ _ (by decide) (by decide)
example : bewilligungZuErteilen .ja musterGruende ⟨2027, 1, 4⟩ = some .ja := geeignet_ohne_grund _ _ (by decide) (by decide)
example : bewilligungZuErteilen .offen musterGruende ⟨2027, 1, 4⟩ = some .offen := by decide
example : versagungsgrund { musterGruende with sexualdelikt := true } = .ja := by decide
example : versagungsgrund { musterGruende with sexualdelikt := true, getilgt := true } = .nein := by decide
example : versagungsgrund { musterGruende with verurteiltMitVermutung := .ja } = .ja := by decide
example : versagungsgrund { musterGruende with krankheitOderSucht := .ja } = .ja := by decide
example : versagungsgrund { musterGruende with betreuungsdefizite := .ja } = .ja := by decide
example : versagungsgrund { musterGruende with keineRaeume := .offen } = .offen := by decide

/- Übernahme am Montag 4. 1. 2027: acht Tage später ist Dienstag, der 12. 1. -/
example : antragRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ .ja = some .ja := by decide +kernel
example : antragRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 13⟩ .ja = some .nein := by decide +kernel
example : antragRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ .nein = some .nein := by decide +kernel
/- Übernahme am 16. 12. 2026: rechnerisch 24. 12.; nach § 33 Abs 2 AVG frei bis 28. 12., nach Art 5 EuFrÜb nicht. -/
theorem frist_ueber_weihnachten : antragRechtzeitig ⟨2026, 12, 16⟩ ⟨2026, 12, 24⟩ .ja = some .ja
    ∧ antragRechtzeitig ⟨2026, 12, 16⟩ ⟨2026, 12, 28⟩ .ja = some .offen
    ∧ antragRechtzeitig ⟨2026, 12, 16⟩ ⟨2026, 12, 29⟩ .ja = some .nein := by decide +kernel
example : antragsFristEnde ⟨2013, 12, 30⟩ = none := by decide +kernel

example : anhoerungNoetig ⟨2017, 1, 4⟩ ⟨2027, 1, 4⟩ .ja .ja = .ja := by decide +kernel
example : anhoerungNoetig ⟨2017, 1, 5⟩ ⟨2027, 1, 4⟩ .ja .nein = .nein := by decide +kernel
example : anhoerungNoetig ⟨2019, 1, 5⟩ ⟨2027, 1, 4⟩ .nein .nein = .ja := by decide +kernel
example : uebernahmeAnzeige true ⟨2027, 1, 4⟩ = some .unverzueglich := by decide +kernel
example : uebernahmeAnzeige false ⟨2027, 1, 4⟩ = none := by decide +kernel
example : uebernahmeAnzeige true ⟨2013, 12, 30⟩ = none := by decide +kernel
example : vorlaeufigErlaubt musterBetreuung ⟨2027, 1, 4⟩ .ja = some .ja := by decide +kernel
example : vorlaeufigErlaubt musterBetreuung ⟨2027, 1, 4⟩ .nein = some .nein := by decide +kernel
example : vorlaeufigErlaubt { musterBetreuung with geburt := ⟨2010, 3, 1⟩ } ⟨2027, 1, 4⟩ .ja = none := by decide +kernel
-- Grenze 14: am 14. Geburtstag nicht mehr, am Tag davor noch.
example : vorlaeufigErlaubt { musterBetreuung with geburt := ⟨2013, 1, 4⟩ } ⟨2027, 1, 4⟩ .ja = none := by decide +kernel
example : vorlaeufigErlaubt { musterBetreuung with geburt := ⟨2013, 1, 5⟩ } ⟨2027, 1, 4⟩ .ja = some .ja := by decide +kernel
example : vorlaeufigErlaubt { musterBetreuung with elternOderBetraute := true } ⟨2027, 1, 4⟩ .ja = none := by decide +kernel
example : vorlaeufigErlaubt { musterBetreuung with naheAngehoerige := true } ⟨2027, 1, 4⟩ .ja = none := by decide +kernel
example : vorlaeufigErlaubt { musterBetreuung with volleErziehung := true } ⟨2027, 1, 4⟩ .ja = none := by decide +kernel
example : zuEntziehen .ja musterGruende .nein .nein ⟨2027, 1, 4⟩ = some .nein := by decide
example : zuEntziehen .ja musterGruende .nein .ja ⟨2027, 1, 4⟩ = some .ja := by decide
example : zuEntziehen .nein musterGruende .nein .nein ⟨2027, 1, 4⟩ = some .ja := by decide

/-- Lesart § 27 Abs 7: Ein Fall des Abs 4 genügt ohne besonderes Erfordernis des Kindeswohls. -/
theorem entziehung_bei_wegweisung :
    zuEntziehen .ja { musterGruende with wegweisung := true } .nein .nein ⟨2027, 1, 4⟩ = some .ja := by decide

-- Frühjahr 2020: am 11. Mai noch offen, danach nein.
example : antragRechtzeitig ⟨2020, 3, 20⟩ ⟨2020, 5, 11⟩ .ja = some .offen ∧ antragRechtzeitig ⟨2020, 3, 20⟩ ⟨2020, 5, 12⟩ .ja = some .nein := by
  decide +kernel

end AustrianLawLean.KKJHG.Pflege
