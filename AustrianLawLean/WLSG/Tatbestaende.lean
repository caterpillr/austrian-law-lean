import AustrianLawLean.WLSG.Strafrahmen
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Landes-Sicherheitsgesetz (WLSG): Anstand, Lärm, Belästigung, Bettelei, Wegweisung

Fassung: RIS, Landesrecht Wien, Gesetzesnummer 20000160, Stand 25. Dezember 2026. § 1 `LWI40003089`, § 2 `LWI40003090`, § 3
`LWI40003091` (Fassungen ab 1. Jänner 2014; dieselbe Fassung gilt im Abruf zum 1. Jänner 2015). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 1 Abs 1** (Auszug): „Wer 1. den öffentlichen Anstand verletzt oder 2. ungebührlicherweise störenden Lärm erregt oder
  3. eine Person an einem öffentlichen Ort zu einer Handlung oder Duldung auffordert, die deren sexuelle Sphäre betrifft und von
  dieser Person unerwünscht ist, begeht eine Verwaltungsübertretung“.
* **§ 2 Abs 1:** „Wer an einem öffentlichen Ort a) in aufdringlicher oder aggressiver oder gewerbsmäßiger Weise oder als
  Beteiligter an einer organisierten Gruppe um Geld oder geldwerte Sachen bettelt, oder b) eine unmündige minderjährige Person
  zum Betteln, in welcher Form auch immer, veranlasst oder diese bei der Bettelei mitführt, begeht eine Verwaltungsübertretung“.
* **§ 3 Abs 1** (Auszug): „Organe des öffentlichen Sicherheitsdienstes können Personen anweisen, folgendes Verhalten einzustellen“.
* **§ 3 Abs 2:** „Eine unzumutbare Belästigung im Sinne des Abs. 1 Z 1 bzw. eine unzumutbare Beeinträchtigung im Sinne des
  Abs. 1 Z 3 ist auch dann gegeben, wenn das Verhalten geeignet ist, bei anderen Personen durch unmittelbare Wahrnehmung
  berechtigten Anstoß zu erregen, und wenn es entweder nicht bloß kurze Zeit aufrechterhalten oder in einem vom Verursacher
  offenbar nicht mehr kontrollierbaren Rauschzustand gesetzt wird.“
* **§ 3 Abs 3 Satz 3:** „Bei Personen, die offensichtlich zur Wahrnehmung einer Anweisung bzw. Abmahnung nicht fähig sind,
  entfallen diese Voraussetzungen vor einer solchen Wegweisung.“
* **§ 3 Abs 4** (Auszug): „Wer sich bei einer Wegweisung gemäß Abs. 3 der unmittelbaren Zwangsanwendung widersetzt oder innerhalb
  von zwölf Stunden in den Bereich von 150 Metern im Umkreis des Ortes, von dem er weggewiesen wurde, ohne rechtfertigenden
  Grund“ […] „zurückkehrt“.

## Geltungsbeginn

Alle Funktionen mit Tattag liefern `none` vor dem 1. Jänner 2014 (ältere Fassungen sind nicht modelliert).

## Rechtsprechung

* VfGH 18. 6. 2019, E5004/2018 (ECLI:AT:VFGH:2019:E5004.2018), zu § 1 Abs 1 und Art 10 EMRK: »Die Äußerung einer Meinung als solche kann, sofern sie nicht aus anderen – zulässigen – Gründen verpönt ist, grundsätzlich keine Anstandsverletzung sein.« Er lässt eine Bestrafung zu, wenn die Art der Äußerung die Grenzen des Anstandes so überschreitet, dass ein Eingriff zwingend erscheint: Eingabe `aeusserungUeberschreitet`.
* VfGH 30. 9. 1997, B3516/96 (ECLI:AT:VFGH:1997:B3516.1996), zu § 1 Abs 1 Z 2: Lärm durch Klavierspielen; die Behörde musste die
  Kunstfreiheit (Art 17a StGG) abwägen. Das Ergebnis der Abwägung ist offen: Eingabe `kunstUeberwiegt`.
* VfGH 12. 10. 2012, G134/10 (ECLI:AT:VFGH:2012:G134.2010), zu § 2 Abs 1 lit a: »Da §2 Abs1 lita WLSG kein absolutes Bettelverbot normiert, sondern bloß eine weitere, qualifizierte Form der Bettelei erfasst und zumindest die stille Bettelei zur Überbrückung einer Notlage weiterhin erlaubt«. Der Satz `wien_stille_bettelei_keine`.
* VfGH 1. 10. 2013, B1208/2012 (ECLI:AT:VFGH:2013:B1208.2012): Ob dieselbe Bettelei auch nach § 81 SPG bestraft werden darf,
  ist zu prüfen; das Modell entscheidet darüber nicht.
* VwGH 29. 1. 2009, 2006/09/0202, zu § 1 Abs 1 Z 2: »Nach dem Wr LSicherheitsG 1993 ist nicht schon die Erregung von störendem Lärm strafbar, sondern es muss als zweites Tatbestandsmerkmal hinzukommen, dass dieser ungebührlicher Weise erregt wurde.« (ECLI:AT:VWGH:2009:2006090202.X03). So rechnet `laermerregung`.
* VwGH 6. 3. 2008, 2004/09/0154 (ECLI:AT:VWGH:2008:2004090154.X02): Das Wort ‚Widerstand‘ allein verletzt den Anstand nicht; es
  kommt auf die Begleitumstände an. VwGH 27. 2. 2003, 2002/09/0146 (ECLI:AT:VWGH:2003:2002090146.X01): Beschimpfungen
  gegenüber Sicherheitswachebeamten erfüllten den Tatbestand. Beides ist die Wertung `verletzt`.

* VwGH 1. 7. 2010, 2008/09/0149 (ECLI:AT:VWGH:2010:2008090149.X04), zu § 1 Abs 1 Z 2: Für den Lärm einer Anlage können speziellere
  Regeln vorgehen; dann ist er nicht nach diesem Gesetz zu ahnden. `laermerregung` nimmt an, dass keine vorgeht.

## Befunde

* `wien_stille_bettelei_keine`: Wer ohne Aufdringlichkeit, Aggression, Gewerbsmäßigkeit und Gruppe bettelt und kein Kind unter 14
  dabei hat, begeht keine Übertretung nach § 2 (für jeden Sachverhalt; am Ort öffentlich oder nicht).
* `bettelei_kind_unter14`: Ein Kind unter 14 mitzuführen ist auch bei sonst stiller Bettelei eine Übertretung; ab dem
  14. Geburtstag des Kindes nicht mehr (für jedes Datum).
* `abs2_braucht_dauer_oder_rausch`: Die erweiterte Fiktion der Belästigung greift nie bei kurzem Verhalten in kontrolliertem
  Zustand, auch wenn es Anstoß erregt.
* `abs2_nicht_fuer_zugang`: Die Fiktion des Abs 2 gilt nur für Z 1 und Z 3, nicht für das Behindern des Zugangs (Z 2).

## Nicht modelliert

* § 1 Abs 2 bis 4 und Abs 6 (Sicherstellung und Ausfolgung von Lärmgeräten, andere Lärmvorschriften); die Frist des Abs 5 steht in
  `Landespolizeistrafrecht.Tatbestaende`, die Verwertung nicht.
* § 2 Abs 2 (Verfall): `Landespolizeistrafrecht.Tatbestaende.verfallWien`. § 2 Abs 3 (Subsidiarität): `WLSG.Strafen`.
* § 3 Abs 3 Satz 2 (Schonung bei der Wegweisung), § 4 (Informationspflichten), § 5 (Zuständigkeit; § 33a VStG gilt nicht).
* Verschulden (§ 5 VStG), Strafbemessung und Verjährung (§§ 19, 31 VStG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 3 WLSG (Wien): Tatbestände Anstand, Lärm, Bettelei, Anweisung und Wegweisung | `wien_stille_bettelei_keine`, `bettelei_kind_unter14`, `abs2_braucht_dauer_oder_rausch`

namespace AustrianLawLean.WLSG.Tatbestaende

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Erster Tag der modellierten Fassung. -/
def giltAb : Datum := ⟨2014, 1, 1⟩

/-- Wertet `w` nur für Tattage ab `giltAb` aus. -/
def seit {α : Type} (tat : Datum) (w : α) : Option α := if Datum.lt tat giltAb then none else some w

/-- § 1 Abs 1 Z 1 mit VfGH E5004/2018. `verletzt` ist die Wertung, ob das Verhalten den öffentlichen Anstand verletzt;
bei einer Meinungsäußerung (`meinung`) kommt `aeusserungUeberschreitet` hinzu (überschreitet die Art der Äußerung die Grenzen des
Anstandes so, dass ein Eingriff zwingend erscheint?). *Anwendung* des Erkenntnisses, das zum Transparent im Stadion erging.

@key 20000160/p1/abs1/satz1
@key 20000160/p1/abs1/z1 -/
def anstandsverletzung (tat : Datum) (verletzt : Wertung) (meinung : Bool) (aeusserungUeberschreitet : Wertung) :
    Option Wertung :=
  seit tat (if meinung then und verletzt aeusserungUeberschreitet else verletzt)

/-- § 1 Abs 1 Z 2: störender Lärm, ungebührlicherweise erregt. Bei künstlerischer Tätigkeit (`kunst`) ist die Kunstfreiheit
abzuwägen (VfGH B3516/96); überwiegt sie, entfällt die Übertretung (*Lesart* der Abwägungspflicht).

@key 20000160/p1/abs1/z2

@nicht-modelliert 20000160/p1/abs2: Sicherstellen und Außerbetriebsetzen von Lärmgeräten (Befugnis der Organe), kein Tatbestand
@nicht-modelliert 20000160/p1/abs3: an wen ausgefolgt wird, ist nicht gerechnet; modelliert sind nur Frist und Verfall des Abs 5
@nicht-modelliert 20000160/p1/abs4: an wen das Verlangen vor der Übergabe an die Behörde gerichtet werden kann, ändert Frist und Verfall nicht
@nicht-modelliert 20000160/p1/abs6: Vorbehalt anderer Landesvorschriften, hier ohne eigene Regel -/
def laermerregung (tat : Datum) (stoerend ungebuehrlich : Wertung) (kunst : Bool) (kunstUeberwiegt : Wertung) :
    Option Wertung :=
  seit tat (und (und stoerend ungebuehrlich) (if kunst then nicht kunstUeberwiegt else .ja))

/-- § 1 Abs 1 Z 3: Aufforderung einer Person an einem öffentlichen Ort zu einer Handlung oder Duldung, die deren sexuelle
Sphäre betrifft und von ihr unerwünscht ist.

@key 20000160/p1/abs1/z3 -/
def sexuelleAufforderung (tat : Datum) (oeffentlich aufgefordert : Bool) (sexuelleSphaere : Wertung) (unerwuenscht : Bool) :
    Option Wertung :=
  seit tat (und (ofBool (oeffentlich && aufgefordert && unerwuenscht)) sexuelleSphaere)

/-- Sachverhalt einer Bettelei (§ 2 Abs 1). -/
structure Bettelei where
  oeffentlich : Bool
  /-- Um Geld oder geldwerte Sachen. -/
  umGeld : Bool
  aufdringlichOderAggressiv : Wertung
  /-- „gewerbsmäßig“ definiert das Gesetz nicht (VfGH G134/10). -/
  gewerbsmaessig : Wertung
  organisierteGruppe : Wertung
  /-- Geburtsdatum der Person, die zum Betteln veranlasst oder mitgeführt wird; `none`: keine. -/
  kindGeboren : Option Datum
  /-- Diese Person wird zum Betteln veranlasst. -/
  veranlasst : Bool

/-- Ist die mitgeführte oder veranlasste Person unmündig (unter 14 Jahren, § 21 ABGB)? -/
def unmuendig (tat : Datum) (geboren : Option Datum) : Bool :=
  match geboren with
  | none => false
  | some g => !Datum.vollendetAmAnfang g tat 14

/-- § 2 Abs 1: lit a (qualifizierte Bettelei) oder lit b (unmündige Person). Der Vorbehalt des § 2 Abs 3 (Subsidiarität) ist hier
nicht gerechnet (`WLSG.Strafen`). Beide gelten nur am öffentlichen Ort. Lit b:
veranlasst wird, oder mitgeführt wird „bei der Bettelei“; das Mitführen setzt also voraus, dass um Geld gebettelt wird (`umGeld`).

@key 20000160/p2/abs1 -/
def bettelei (tat : Datum) (b : Bettelei) : Option Wertung :=
  seit tat (und (ofBool b.oeffentlich)
    (oder (und (ofBool b.umGeld) (oder b.aufdringlichOderAggressiv (oder b.gewerbsmaessig b.organisierteGruppe)))
      (ofBool (unmuendig tat b.kindGeboren && (b.veranlasst || b.umGeld)))))

/-- Für jeden Sachverhalt ohne eines der Merkmale und ohne unmündige Person gibt es keine Übertretung (ab 2014). -/
theorem wien_stille_bettelei_keine (tat : Datum) (o u : Bool) (h : Datum.lt tat giltAb = false) :
    bettelei tat ⟨o, u, .nein, .nein, .nein, none, false⟩ = some .nein := by
  cases o <;> cases u <;> simp [bettelei, seit, h, unmuendig, und, oder, ofBool]

/-- Wird eine unmündige Person am öffentlichen Ort bei der Bettelei mitgeführt, liegt die Übertretung unabhängig von den
Merkmalen der lit a vor. -/
theorem bettelei_kind_unter14 (tat g : Datum) (v : Bool) (x y z : Wertung) (h : Datum.lt tat giltAb = false)
    (hk : Datum.vollendetAmAnfang g tat 14 = false) :
    bettelei tat ⟨true, true, x, y, z, some g, v⟩ = some .ja := by
  cases v <;> cases x <;> cases y <;> cases z <;>
    simp [bettelei, seit, h, unmuendig, hk, und, oder, ofBool]

/-- Ab dem 14. Geburtstag des Kindes genügt das Mitführen nicht mehr. -/
theorem bettelei_kind_ab14 (tat g : Datum) (h : Datum.lt tat giltAb = false)
    (hk : Datum.vollendetAmAnfang g tat 14 = true) :
    bettelei tat ⟨true, true, .nein, .nein, .nein, some g, true⟩ = some .nein := by
  simp [bettelei, seit, h, unmuendig, hk, und, oder, ofBool]

/-- Am Tag vor dem 14. Geburtstag unmündig, am Geburtstag nicht mehr. Ein Kind dabei, ohne dass jemand bettelt oder es dazu
veranlasst wird: keine Übertretung. -/
example : bettelei ⟨2026, 5, 3⟩ ⟨true, true, .nein, .nein, .nein, some ⟨2012, 5, 4⟩, false⟩ = some .ja ∧
    bettelei ⟨2026, 5, 4⟩ ⟨true, true, .nein, .nein, .nein, some ⟨2012, 5, 4⟩, false⟩ = some .nein ∧
    bettelei ⟨2026, 5, 3⟩ ⟨true, false, .nein, .nein, .nein, some ⟨2012, 5, 4⟩, false⟩ = some .nein ∧
    bettelei ⟨2026, 5, 3⟩ ⟨true, false, .nein, .nein, .nein, some ⟨2012, 5, 4⟩, true⟩ = some .ja := by decide +kernel

/-- Gewerbsmäßig offen: Ergebnis offen; vor 2014 keine Aussage. -/
example : bettelei ⟨2026, 1, 2⟩ ⟨true, true, .nein, .offen, .nein, none, false⟩ = some .offen ∧
    bettelei ⟨2013, 12, 31⟩ ⟨true, true, .ja, .ja, .ja, none, false⟩ = none := by decide +kernel

/-- Die drei Ziffern des § 1 Abs 1 an je einem Beispiel. -/
example : anstandsverletzung ⟨2026, 1, 2⟩ .ja true .nein = some .nein ∧ anstandsverletzung ⟨2026, 1, 2⟩ .ja true .ja = some .ja ∧
    anstandsverletzung ⟨2026, 1, 2⟩ .ja false .nein = some .ja ∧
    laermerregung ⟨2026, 1, 2⟩ .ja .ja true .offen = some .offen ∧ laermerregung ⟨2026, 1, 2⟩ .ja .nein false .nein = some .nein ∧
    sexuelleAufforderung ⟨2026, 1, 2⟩ true true .ja true = some .ja ∧
    sexuelleAufforderung ⟨2026, 1, 2⟩ false true .ja true = some .nein := by decide +kernel

/-! ## § 3: Anweisung und Wegweisung -/

/-- Verhalten gegenüber anderen Personen an öffentlichen Orten (§ 3 Abs 1 und 2). -/
structure Verhalten where
  oeffentlich : Bool
  belaestigtUnzumutbar : Wertung
  behindertZugang : Bool
  beeintraechtigtGebrauchUnzumutbar : Wertung
  /-- Geeignet, durch unmittelbare Wahrnehmung berechtigten Anstoß zu erregen. -/
  anstossGeeignet : Wertung
  nichtBlossKurz : Wertung
  unkontrollierbarerRausch : Wertung
  /-- Betrifft das Verhalten den Gebrauch öffentlicher Einrichtungen (Z 3) oder Personen (Z 1)? -/
  gegenPersonen : Bool
  beimGebrauch : Bool

/-- Die erweiterte Belästigung des § 3 Abs 2. -/
def erweitert (v : Verhalten) : Wertung := und v.anstossGeeignet (oder v.nichtBlossKurz v.unkontrollierbarerRausch)

/-- § 3 Abs 1 mit Abs 2: Ist eine Anweisung zulässig? Abs 2 erweitert nur Z 1 (`gegenPersonen`) und Z 3 (`beimGebrauch`), nicht Z 2.

@key 20000160/p3/abs1
@key 20000160/p3/abs2 -/
def anweisungZulaessig (v : Verhalten) : Wertung :=
  und (ofBool v.oeffentlich)
    (oder (oder v.belaestigtUnzumutbar (und (ofBool v.gegenPersonen) (erweitert v)))
      (oder (ofBool v.behindertZugang)
        (oder v.beeintraechtigtGebrauchUnzumutbar (und (ofBool v.beimGebrauch) (erweitert v)))))

/-- Bloß kurzes Verhalten in kontrolliertem Zustand wird durch Abs 2 nicht zur Belästigung. -/
theorem abs2_braucht_dauer_oder_rausch (v : Verhalten) (h1 : v.nichtBlossKurz = .nein) (h2 : v.unkontrollierbarerRausch = .nein) :
    erweitert v = .nein := by
  cases hv : v.anstossGeeignet <;> simp [erweitert, hv, h1, h2, und, oder]

/-- Abs 2 wirkt nicht auf Z 2: Wer weder Personen noch den Gebrauch betrifft, wird durch Anstoß allein nicht anweisbar. -/
theorem abs2_nicht_fuer_zugang (v : Verhalten) (h1 : v.gegenPersonen = false) (h2 : v.beimGebrauch = false)
    (h3 : v.behindertZugang = false) (h4 : v.belaestigtUnzumutbar = .nein) (h5 : v.beeintraechtigtGebrauchUnzumutbar = .nein) :
    anweisungZulaessig v = .nein := by
  cases ho : v.oeffentlich <;> cases hv : erweitert v <;>
    simp [anweisungZulaessig, ho, h1, h2, h3, h4, h5, hv, und, oder, ofBool]

/-- § 3 Abs 3: Wegweisung durch unmittelbaren Zwang. Regelfall: Anweisung (zulässig) erteilt, abgemahnt und nicht befolgt.
Ist die Person offensichtlich nicht fähig, die Anweisung oder Abmahnung wahrzunehmen, entfallen diese Voraussetzungen; das
Verhalten nach Abs 1 muss trotzdem vorliegen (*Lesart*).

@key 20000160/p3/abs3 -/
def wegweisungZulaessig (v : Verhalten) (angewiesen abgemahnt nichtBefolgt wahrnehmungsunfaehig : Bool) : Wertung :=
  und (anweisungZulaessig v) (ofBool (wahrnehmungsunfaehig || (angewiesen && abgemahnt && nichtBefolgt)))

/-- Sachverhalt nach einer Wegweisung (§ 3 Abs 4). -/
structure NachWegweisung where
  /-- War es eine Wegweisung „gemäß Abs. 3“ (`wegweisungZulaessig`)? -/
  wegweisungNachAbs3 : Wertung
  widersetzt : Bool
  zurueckgekehrt : Bool
  /-- Minuten zwischen Wegweisung und Rückkehr. -/
  minutenSeitWegweisung : Nat
  /-- Abstand zum Ort, von dem weggewiesen wurde, in Metern. -/
  meter : Nat
  rechtfertigenderGrund : Wertung

/-- § 3 Abs 4: Widerstand gegen den Zwang, oder Rückkehr innerhalb von zwölf Stunden in den Bereich von 150 Metern ohne
rechtfertigenden Grund; in beiden Fällen nach einer Wegweisung gemäß Abs 3. **Lesart:** „innerhalb von zwölf Stunden“ und „im
Umkreis“ schließen 720 Minuten und 150 Meter ein. Die Subsidiarität gegenüber gerichtlich strafbaren Taten steht in
`WLSG.Strafen.wegweisungVerwaltungsrechtlich`.

@key 20000160/p3/abs4 -/
def wegweisungMissachtet (n : NachWegweisung) : Wertung :=
  und n.wegweisungNachAbs3 (oder (ofBool n.widersetzt)
    (und (ofBool (n.zurueckgekehrt && decide (n.minutenSeitWegweisung ≤ 720) && decide (n.meter ≤ 150)))
      (nicht n.rechtfertigenderGrund)))

/-- Die zwölf Stunden und die 150 Meter an beiden Seiten; ein rechtfertigender Grund deckt die Rückkehr, nicht den Widerstand;
ohne Wegweisung nach Abs 3 keine Übertretung. -/
example : wegweisungMissachtet ⟨.ja, false, true, 720, 150, .nein⟩ = .ja ∧
    wegweisungMissachtet ⟨.ja, false, true, 721, 150, .nein⟩ = .nein ∧
    wegweisungMissachtet ⟨.ja, false, true, 720, 151, .nein⟩ = .nein ∧
    wegweisungMissachtet ⟨.ja, false, true, 10, 0, .ja⟩ = .nein ∧ wegweisungMissachtet ⟨.ja, false, true, 10, 0, .offen⟩ = .offen ∧
    wegweisungMissachtet ⟨.ja, true, false, 9999, 9999, .ja⟩ = .ja ∧ wegweisungMissachtet ⟨.ja, false, false, 0, 0, .nein⟩ = .nein ∧
    wegweisungMissachtet ⟨.nein, true, true, 0, 0, .nein⟩ = .nein := by decide

/-- Beispiel: kurzes, kontrolliertes Anstoßverhalten; Dauerverhalten dagegen ist anweisbar, die Wegweisung braucht Abmahnung. -/
example :
    anweisungZulaessig ⟨true, .nein, false, .nein, .ja, .nein, .nein, true, false⟩ = .nein ∧
    anweisungZulaessig ⟨true, .nein, false, .nein, .ja, .ja, .nein, true, false⟩ = .ja ∧
    wegweisungZulaessig ⟨true, .nein, true, .nein, .nein, .nein, .nein, false, false⟩ true false true false = .nein ∧
    wegweisungZulaessig ⟨true, .nein, true, .nein, .nein, .nein, .nein, false, false⟩ true true true false = .ja ∧
    wegweisungZulaessig ⟨true, .nein, true, .nein, .nein, .nein, .nein, false, false⟩ false false false true = .ja := by decide

/-- Eine Verordnung der Gemeinde sieht das Gesetz weder für Betteln noch für Lärm vor. -/
def gemeindeDarfBettelnBeschraenken : Bool := false

/-- Wie `gemeindeDarfBettelnBeschraenken`, für Lärm (§ 1). -/
def gemeindeDarfLaermBeschraenken : Bool := false

end AustrianLawLean.WLSG.Tatbestaende
