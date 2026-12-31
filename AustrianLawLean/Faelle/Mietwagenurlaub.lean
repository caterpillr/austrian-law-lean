import AustrianLawLean.KFG.Kennzeichen
import AustrianLawLean.KFG.Zulassungsstelle
import AustrianLawLean.KFG.Mietfahrzeug
import AustrianLawLean.KFG.Lenkerauskunft
import AustrianLawLean.KFG.Strafen
import AustrianLawLean.KFG.Strafrahmen
import AustrianLawLean.BStMG.Mautschuldner

/-!
# Fall 6.18: Der Mietwagen, das Radarfoto, die Maut und das Wunschkennzeichen

## Sachverhalt

Die Berger Autoverleih GmbH in Linz ist Zulassungsbesitzerin eines Pkw (höchstens 3,5 Tonnen) mit dem
Wunschkennzeichen „L BERG1“, das ihr am 15. Jänner 2012 zugewiesen wurde. Am 10. November 2026
vermietet sie den Pkw ohne Lenker an Herrn Zeller. Am 14. November 2026 fährt Zeller auf der A1, ohne
eine digitale Vignette für das Kennzeichen registriert zu haben; am 20. November wird das Fahrzeug im
Ortsgebiet geblitzt. Die Behörde fragt die GmbH nach dem Lenker; die schriftliche Aufforderung wird am
Montag, 30. November 2026, zugestellt. Die GmbH antwortet am 4. Dezember: ‚Das Fahrzeug war an Herrn
Zeller vermietet‘ (mit seiner Anschrift), ohne zu sagen, ob mit oder ohne Lenker. Am Dienstag,
1. Dezember 2026, hat die ASFINAG der GmbH als Zulassungsbesitzerin eine schriftliche Aufforderung zur
Zahlung der Ersatzmaut ausgefertigt (§ 19 Abs 4 BStMG). Am 6. Dezember 2026 überlegt die Geschäftsführerin
außerdem, das Wunschkennzeichen verlängern zu lassen.

Genügt die Antwort? Was passiert, wenn sie klarer ist, wenn Zeller aus einem anderen EU-Staat mietet oder
ein Omnibus für eine private Fahrt vermietet wird? Wer schuldet die Maut, wer wird straflos, wenn die GmbH
die Ersatzmaut zahlt, und was gilt bei einem Lkw über 3,5 Tonnen? Bis wann und wie teuer ist die
Verlängerung des Wunschkennzeichens, und was geschieht, wenn man sie versäumt oder das Kennzeichen eine
anstößige Ziffernfolge enthält?

## Was der Fall zeigt

* **Die Antwort „vermietet an Zeller“ genügt, wenn ohne Lenker vermietet wurde; nur ausdrückliches Offenlassen
  genügt nicht:** Bei der Vermietung ohne Beistellung eines Lenkers erfüllt der Mieter die Auskunftspflicht
  „anstelle des Zulassungsbesitzers“ (§ 103a Abs 1 Z 3 KFG). Das Fristende der Anfrage ist der 14. Dezember
  2026. Aus der Auskunft, an eine namentlich genannte Person vermietet zu haben, ist zu schließen, dass ohne
  Lenker vermietet wurde (VwGH 90/03/0164 X03); wer ausdrücklich offenlässt, ob mit oder ohne Lenker, verletzt
  die Pflicht (X01; `berger_auskunft`). Mit der Nennung wird Zeller auskunftspflichtig; die Geldstrafe bis 10 000 Euro nach § 134 Abs 1 KFG droht dann ihm,
  nicht mehr der GmbH.
* **Varianten (`berger_varianten_miete`):** Mietet Zeller aus einem anderen EU-Staat, geht die Anfrage
  direkt an ihn (§ 103a Abs 2 Satz 2); bei einem Omnibus für eine unentgeltliche private Personenbeförderung
  gelten die Regeln des § 103a nicht (Abs 4), der Zulassungsbesitzer bleibt auskunftspflichtig; für den
  Zustand des Fahrzeuges sind immer beide verantwortlich (VwGH Ra 2025/02/0190).
* **Maut: Die GmbH und Zeller schulden sie gemeinsam; zahlt die GmbH die Ersatzmaut rechtzeitig, ist
  Zeller straflos:** Mautschuldner sind Lenker und Zulassungsbesitzer zur ungeteilten Hand (§ 4 BStMG);
  die Ersatzmaut macht die Tat straflos, wenn „der Mautschuldner“ der Aufforderung entspricht (§ 20
  Abs 5), die Frist von vier Wochen ab Ausfertigung endet am 29. Dezember 2026. Zahlt jemand, der weder
  Lenker noch Zulassungsbesitzer ist, bewirkt das im Modell nichts. Wer die Frist versäumt, steht vor dem
  Strafrahmen von 300 bis 3 000 Euro (`berger_maut`). Bei einem Lkw über 3,5 Tonnen haftet die GmbH
  zusätzlich für die Geldstrafe des Mieters (§ 23 Abs 1), bei der Vignette nicht (`berger_haftung`).
* **Wunschkennzeichen: 15 Jahre, Verlängerung ab sechs Monaten vorher, 214 Euro:** Das Recht endet am
  15. Jänner 2027; der Antrag ist seit 15. Juli 2026 möglich und kostet 200 Euro Abgabe plus 14 Euro
  Kostenbeitrag. Wer ihn nach dem 15. Jänner 2027 stellt, ist zu spät; dann sind die Tafeln
  zurückzugeben und es gibt ein Standardkennzeichen (§ 48a Abs 8b); die digitale Jahresvignette darf auf
  das neue Kennzeichen umregistriert werden (§ 11 Abs 5 BStMG, `berger_wunschkennzeichen`).
* **Eine anstößige Ziffernfolge bei einem Altkennzeichen (Variante, `berger_altes_kennzeichen`):** Hätte
  das Kennzeichen „88“ enthalten, wäre es nach dem Wortlaut des § 48a Abs 2 lit d nicht anstößig, nach
  VwGH Ro 2023/11/0016 schon; als vor der Novelle 2015 zugewiesenes Altkennzeichen dürfte es bis zum Ende
  der 15 Jahre geführt, aber nicht verlängert werden (§ 132 Abs 30); der Antrag ginge an die Behörde
  (siehe Spannung in `KFG/Kennzeichen`).
* **Zulassungsstelle (`berger_zulassungsstelle`):** Für die Zulassung durch eine Zulassungsstelle gilt als
  Standort der Ort der hauptsächlichen Verfügung; erledigt sie einen am 7. Dezember 2026 eingelangten
  Antrag nicht binnen einer Woche, kann ab 15. Dezember die Behörde angerufen werden.

## Verwendete Normen

RIS, geltende Fassung am 6. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
KFG § 103 (`NOR40253991`), § 103a (`NOR40034359`), § 134 (`NOR40279612`), § 48 (`NOR40279588`),
§ 48a (`NOR40277029`), § 49 (`NOR40277030`), § 40 (`NOR40279586`), § 40b (`NOR40277023`), § 132
(`NOR40279611`); BStMG § 4 (`NOR40033299`), § 11 (`NOR40272738`), § 19 (`NOR40272742`), § 20
(`NOR40256531`), § 23 (`NOR40033318`).

## Nicht modelliert

* Die Geschwindigkeitsübertretung selbst (siehe Fall 6.15 und `StVO/Geschwindigkeit`), das Verschulden
  der GmbH nach § 5 VStG, Rückgriffsansprüche der GmbH gegen Zeller aus dem Mietvertrag, die Anfrage an
  Zeller und seine Frist, Verjährung.
* Die Preise der Vignette 2027 (nach § 12 Abs 6 BStMG, siehe `BStMG/Vignette`), die Mautordnung, die
  tatsächliche Höhe der Ersatzmaut (Parameter), ob Zeller die Vignette für das Kennzeichen noch gekauft
  hat.
* Die Prüfung, ob die Kombination „88“ in der Verordnung (§ 26 Abs 8 KDV) steht; das Modell nimmt den
  Anstoß als Parameter.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 6.18: Mietwagen, Radarfoto, Maut, Wunschkennzeichen | `berger_auskunft`, `berger_maut`, `berger_haftung`, `berger_wunschkennzeichen`

namespace AustrianLawLean.Faelle.Mietwagenurlaub

open AustrianLawLean.KFG AustrianLawLean.BStMG AustrianLawLean.AVG.Fristen

/-- Die Vermietung: ohne Lenker, Miete im Inland. -/
def vermietung : Mietfahrzeug.Vermietung := { ohneLenker := true }

/-- Die Anfrage der Behörde: schriftlich, zugestellt am Montag, 30. November 2026. -/
def anfrage : Lenkerauskunft.Anfrage := { schriftlich := true, zugestellt := tagNr 2026 11 30 }

/-- Teil 1: Die Frist endet am Montag, 14. Dezember 2026. Die Antwort „an Zeller vermietet“ ohne Angabe zum
    Lenker genügt (VwGH 90/03/0164 X03), ebenso die klare Angabe „ohne Beistellung eines Lenkers“; dann ist
    Zeller auskunftspflichtig; ausdrückliches Offenlassen genügt nicht (`pflichtVerletzt`); die Angabe des Mieters bei einer Vermietung
    mit Lenker oder eine falsche Angabe genügt nicht. Die Pflicht „anstelle des Zulassungsbesitzers“
    trifft den Mieter. Die Geldstrafe bleibt im Rahmen bis 10 000 Euro. -/
theorem berger_auskunft :
    Lenkerauskunft.fristEnde kalender2026 anfrage = some (tagNr 2026 12 14) ∧
    Mietfahrzeug.folge vermietung true .nenntMieterLaesstOffen = .pflichtVerletzt ∧
    Mietfahrzeug.folge vermietung true .nenntNurMieter = .mieterAuskunftspflichtig ∧
    Mietfahrzeug.folge vermietung true .nenntMieterOhneBeistellung = .mieterAuskunftspflichtig ∧
    Mietfahrzeug.folge { ohneLenker := false } true .nenntMieterOhneBeistellung = .pflichtVerletzt ∧
    Mietfahrzeug.folge vermietung false .nenntLenker = .pflichtVerletzt ∧
    Mietfahrzeug.traeger .par103Abs2 true false = .mieter ∧
    Strafen.geldstrafeImRahmen 10000 = true ∧ Strafen.geldstrafeImRahmen 10001 = false := by
  decide

/-- Varianten: Miete aus dem EU-Ausland: Anfrage direkt an den Mieter; der Standort ist dann der
    Hauptwohnsitz des Mieters; Omnibus für die unentgeltliche private Fahrt (Abs 4): der
    Zulassungsbesitzer bleibt Auskunftspflichtiger; für den Zustand des Fahrzeuges sind bei der Miete
    ohne Lenker beide verantwortlich. -/
theorem berger_varianten_miete :
    Mietfahrzeug.anfrageAn { ohneLenker := true, ausAnderemEuStaat := true } = .mieter ∧
    Zulassungsstelle.dauernderStandort .unternehmung true = .hauptwohnsitzMieter ∧
    Mietfahrzeug.traeger .par103Abs2 true (Mietfahrzeug.ausnahmeAbs4 .privatUnentgeltlich)
      = .zulassungsbesitzer ∧
    Mietfahrzeug.traeger .par103Abs1Z1Zustand true false = .beide ∧
    Mietfahrzeug.erfuellt .beide true false = some true := by
  decide

/-- Die Aufforderung nach Abs 4: ausgefertigt am 1. Dezember 2026. -/
def aufforderungTag : Tag := tagNr 2026 12 1

/-- Teil 2: Die Frist von vier Wochen ab Ausfertigung endet am 29. Dezember 2026. Zahlt die GmbH am
    22. Dezember (richtig), ist die Tat straflos; ebenso, wenn Zeller zahlt; ein Dritter bewirkt das
    nicht; eine Zahlung am 30. Dezember kommt zu spät. Die Maut selbst schulden beide, wer sie zahlt, ist
    gleichgültig. -/
theorem berger_maut :
    Mautprellerei.Aufforderung.fristTage .schriftlichAnZulassungsbesitzer = some 28 ∧
    aufforderungTag + 28 = tagNr 2026 12 29 ∧
    Mautschuldner.straflosDurchZahlung .zulassungsbesitzer
      { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, aufforderungTag),
        zahlung := some (tagNr 2026 12 22) } (tagNr 2026 12 22) = true ∧
    Mautschuldner.straflosDurchZahlung .lenker
      { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, aufforderungTag),
        zahlung := some (tagNr 2026 12 22) } (tagNr 2026 12 22) = true ∧
    Mautschuldner.straflosDurchZahlung .dritter
      { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, aufforderungTag),
        zahlung := some (tagNr 2026 12 22) } (tagNr 2026 12 22) = false ∧
    Mautschuldner.straflosDurchZahlung .zulassungsbesitzer
      { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, aufforderungTag),
        zahlung := some (tagNr 2026 12 30) } (tagNr 2026 12 30) = false ∧
    Mautprellerei.strafrahmenEuro .abs1 = (300, 3000) ∧
    Mautschuldner.offen 730 [(.zulassungsbesitzer, 730)] = 0 ∧
    Mautschuldner.mautschuldner .dritter = false := by
  decide

/-- Teil 2 (Lkw): Hätte die GmbH einen Lkw über 3,5 Tonnen ohne Lenker vermietet, haftete sie dem Grunde
    nach für die Geldstrafe des Mieters wegen der fahrleistungsabhängigen Maut (§ 20 Abs 2), nicht aber
    für die Strafe wegen fehlender Vignette (§ 20 Abs 1) beim Pkw. -/
theorem berger_haftung :
    Mautschuldner.haftung .abs2 true false = .demGrundeNach ∧
    Mautschuldner.haftung .abs1 true false = .keine ∧
    Vignette.mautart { spur := .mehrspurig, gesamtmasseKg := 1800 } = .zeitabhaengig ∧
    Vignette.mautart { spur := .mehrspurig, gesamtmasseKg := 18000 } = .fahrleistungsabhaengig := by
  decide

/-- Das Wunschkennzeichen: erste Zuweisung am 15. Jänner 2012. -/
def erste : Datum := ⟨2012, 1, 15⟩

/-- Teil 3: Das Recht endet am 15. Jänner 2027; der Antrag ist seit 15. Juli 2026 möglich, am 6. Dezember
    2026 zeitgerecht, am 2. Februar 2027 nicht. Die Verlängerung kostet 214 Euro, danach endet das Recht
    erst am 15. Jänner 2042. Nach dem Erlöschen darf die digitale Jahresvignette umregistriert werden;
    ein freiwilliger Wechsel kostet höchstens 20 Euro. Die Form „BERG1“ ist zulässig. -/
theorem berger_wunschkennzeichen :
    Kennzeichen.rechtEnde erste 0 = tagNr 2027 1 15 ∧
    Kennzeichen.rechtEnde erste 1 = tagNr 2042 1 15 ∧
    Kennzeichen.verlaengerungsantragZeitgerecht erste 0 (tagNr 2026 12 6) = true ∧
    Kennzeichen.verlaengerungsantragZeitgerecht erste 0 (tagNr 2027 2 2) = false ∧
    Kennzeichen.verlaengerungEntscheidung erste 0 (tagNr 2026 12 6) true {} = .zulassungsstelleVerlaengert ∧
    Kennzeichen.verlaengerungEntscheidung erste 0 (tagNr 2027 2 2) true {} = .nichtZeitgerecht ∧
    Kennzeichen.verlaengerungKostenCent = 21400 ∧
    Kennzeichen.formRichtig true ['B', 'E', 'R', 'G', '1'] = true ∧
    Mautschuldner.umregistrierung .wunschkennzeichenErloschen false
      = .berechtigtOhneGesetzlichesEntgelt ∧
    Mautschuldner.umregistrierung .freiwillig false = .gegenKostenersatzHoechstens 2000 := by
  decide

/-- Variante: Enthielte das Kennzeichen eine anstößige reine Ziffernkombination („88“), wäre es nach dem
    Wortlaut nicht anstößig, nach dem VwGH schon; das vor der Novelle 2015 zugewiesene Altkennzeichen
    dürfte nicht verlängert werden, der Antrag ginge an die Behörde; ein jüngeres Kennzeichen wäre
    nicht zuzuweisen gewesen. -/
theorem berger_altes_kennzeichen :
    Kennzeichen.anstoessigWortlaut { ziffern := true } = false ∧
    Kennzeichen.anstoessig { ziffern := true } = true ∧
    Kennzeichen.verlaengerungEntscheidung erste 0 (tagNr 2026 12 6) true { ziffern := true }
      = .vorlageAnBehoerdeKeineVerlaengerung ∧
    Kennzeichen.zuzuweisen { formRichtig := true, anstoss := { ziffern := true } } = false := by
  decide

/-- Teil 4: Für die Zulassung durch eine Zulassungsstelle gilt bei einer Unternehmung als Standort der Ort
    der hauptsächlichen Verfügung. Ein am 7. Dezember 2026 eingelangter Antrag ist bis 14. Dezember zu
    erledigen; die Behörde ist erst ab 15. Dezember anrufbar, solange nichts ausgefolgt ist. Ein nicht
    vollinhaltlich stattzugebender Antrag geht an die Behörde. -/
theorem berger_zulassungsstelle :
    Zulassungsstelle.dauernderStandort .unternehmung false = .ortDerVerfuegung ∧
    Zulassungsstelle.fristEnde ⟨2026, 12, 7⟩ = tagNr 2026 12 14 ∧
    Zulassungsstelle.behoerdeAnrufbar ⟨2026, 12, 7⟩ (tagNr 2026 12 15) true = true ∧
    Zulassungsstelle.behoerdeAnrufbar ⟨2026, 12, 7⟩ (tagNr 2026 12 14) true = false ∧
    Zulassungsstelle.zulassungsstelleHandelt false = .vorlageAnBehoerde := by
  decide

/-- Teil 5: Die vorläufige Sicherheit nach § 134 Abs 4 KFG betrug bis 30. September 2026 höchstens 2 180
    Euro, seit 1. Oktober 2026 6 500 Euro; eine Fahrt darf unterbrochen werden, solange sie nicht
    geleistet ist. -/
theorem berger_sicherheit :
    Strafrahmen.sicherheitHoechstEuroAm (tagNr 2026 9 30) = 2180 ∧
    Strafrahmen.sicherheitHoechstEuroAm (tagNr 2026 12 6) = 6500 ∧
    Strafrahmen.fortsetzungVerhindern true false = true := by
  decide

end AustrianLawLean.Faelle.Mietwagenurlaub
