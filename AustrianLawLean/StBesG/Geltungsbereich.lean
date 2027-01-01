import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches und Burgenländisches Stellenbesetzungsgesetz: Geltungsbereich, Entgeltobergrenze (Stmk § 1, § 2 Abs 2; Bgld § 1)

Fassungen: RIS, Landesrecht, Gesetzesnummern `20000538` (Steiermark, Stand 1. Jänner 2027, Abruf 31. Dezember 2026) und
`10000516` (Burgenland, Stand 1. Jänner 2027).
Steiermark: § 1 `LST40008758` und § 2 `LST40008759` (beide seit 23. 12. 2008), § 3 `LST40008760`, § 3a `LST40035258` (1. 9. 2025),
§ 4 `LST40008761` (Inkrafttreten am 23. 12. 2008).
Burgenland: § 1 `LBG12007124` (1. 1. 1999), § 2 `LBG12007125`, § 3 `LBG12007126`, § 4 `LBG12007127` (1. 1. 1999, Inkrafttreten).

Fassung: § 1 (`LST40008758`), § 2 (`LST40008759`), § 3 (`LST40008760`), § 3a (`LST40035258`), § 4 (`LST40008761`). Gesetzesnummer `20000538`.

Fassung: § 1 (`LBG12007124`), § 2 (`LBG12007125`), § 3 (`LBG12007126`), § 4 (`LBG12007127`). Gesetzesnummer `10000516`.

Die Beteiligungen sind Eingaben in einer gemeinsamen Einheit (etwa Cent Nennkapital); die Summe der anderen Gebietskörperschaften
bildet der Aufrufer. Der Gesamtjahresbezug (Steiermark) und die Obergrenze nach dem Steiermärkischen Landes-Bezügegesetz
(LGBl. Nr. 72/1997) sind Eingaben; das Bezügegesetz ist hier nicht modelliert.

@nicht-modelliert 20000538/p2@LST40008759/abs2: Grundgehalt nicht über branchenübliche Grundgehälter, branchenübliche variable Bezüge: Wertung nach Markt, nicht gerechnet.
@nicht-modelliert 20000538/p2@LST40008759/abs3: Pensionsregelung nach § 13 des Steiermärkischen Landes-Bezügegesetzes.
@nicht-modelliert 20000538/p3@LST40008760: Verträge gemäß den Schablonen; übliche Verträge der Branche und Beratung durch Personalberater oder Wirtschaftstreuhänder.
@nicht-modelliert 20000538/p3a@LST40035258: Geschlechtergerechte Bezeichnungen (Sprachregel, keine Rechtsfolge).
@nicht-modelliert 10000516/p2@LBG12007125/abs2: Grundgehalt und Gesamtjahresbezug, erfolgsabhängige Leistungen; Wertung nach wirtschaftlicher Entwicklung.
@nicht-modelliert 10000516/p2@LBG12007125/abs3: Pensionsregelung nach § 15 des Bundesbezügegesetzes.
@nicht-modelliert 10000516/p3@LBG12007126: Verträge müssen den Schablonen entsprechen; ein Vertragsvergleich ist nicht gerechnet.
@nicht-modelliert 20000538/p2@LST40008759/abs1: Auftrag an die Landesregierung; Unternehmungen weiterer Stufen je gesondert.
@nicht-modelliert 10000516/p2@LBG12007125/abs1: Auftrag an die Landesregierung; Unternehmungen weiterer Stufen je gesondert.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Steiermark seit 23. 12. 2008 (§ 4), Burgenland seit 1. 1. 1999 (§ 4). Die Funktionen nehmen den Tag des Vertragsabschlusses und
antworten davor `offen` (frühere Regelungen nicht gelesen).

## Rechtsprechung

Die Suche nach den Titeln der Stellenbesetzungsgesetze der Steiermark und des Burgenlandes (Vwgh, Lvwg, Vfgh; RIS, Stand
31. 12. 2026) ergab keinen Rechtssatz. Eine Suche in den Entscheidungstexten der Justiz am 1. 1. 2027 ergab zu beiden keinen Treffer.

## Befunde

* In Burgenland ist die Geltung für eine Unternehmung nach § 1 lit a und lit b nur dann gegeben, wenn die gemeinsame Beteiligung von Land und
  Gemeinden größer ist als die Summe der anderen Gebietskörperschaften. Liest man lit a als ‚Land für sich oder Gemeinden für sich‘, ist lit a
  in lit b enthalten: Die Geltung hängt nur an der gemeinsamen Beteiligung (`bgld_geltung_nur_gemeinsam`).
* Die steirische Entgeltobergrenze (§ 2 Abs 2 Satz 5) fehlt, wo der Betrag fehlt: `offen` statt „nein“ (`stmkHoechstbezugGewahrt`).

## Modell

Der Vergleich ist streng (größer als), gleich große Beteiligungen erfüllen ihn nicht. Zwischen den beiden Gesetzen gibt es keinen Gleichlauf:
das steirische Gesetz stellt nur auf das Land ab, das burgenländische auf Land und Gemeinden.
-/

-- Modultabelle: Stellenbesetzungsgesetze Steiermark (§§ 1, 2) und Burgenland (§ 1) | `bgld_geltung_nur_gemeinsam`

namespace AustrianLawLean.StBesG.Geltungsbereich

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Steiermark § 1: Unternehmung mit eigener Rechtspersönlichkeit unter der Kontrolle des Rechnungshofes, bei der die Beteiligung des
Landes Steiermark größer ist als die Summe der Beteiligung anderer Gebietskörperschaften.
@key 20000538/p1@LST40008758 -/
def stmkGeltung (abschluss : Datum) (rhKontrolle : Bool) (land andere : Nat) : Wertung :=
  if !Datum.le ⟨2008, 12, 23⟩ abschluss then offen
  else if rhKontrolle && decide (andere < land) then ja else nein

/-- Steiermark § 2 Abs 2 Satz 5: Das Gesamtjahresentgelt (Grundgehalt und leistungsabhängige Teile) darf den höchsten
Gesamtjahresbezug nach dem Steiermärkischen Landes-Bezügegesetz nicht übersteigen. Die Obergrenze ist eine Eingabe in Cent.
Fehlt sie, ist das Ergebnis `offen`. `ja` heißt: Diese Grenze steht nicht entgegen (das Grundgehalt darf außerdem branchenübliche
Grundgehälter nicht übersteigen).
@key 20000538/p2@LST40008759/abs2 -/
def stmkHoechstbezugGewahrt (abschluss : Datum) (entgeltCent : Nat) (obergrenzeCent : Option Nat) : Wertung :=
  if !Datum.le ⟨2008, 12, 23⟩ abschluss then offen
  else match obergrenzeCent with
  | none => offen
  | some o => if entgeltCent ≤ o then ja else nein

/-- **Beispiel:** Das Land hält 70 Einheiten, die anderen 30: Geltung. Gleichstand (50 gegen 50) genügt nicht. Ohne Kontrolle durch den
Rechnungshof gilt nichts. -/
theorem stmk_geltung_beispiel :
    stmkGeltung ⟨2026, 3, 2⟩ true 70 30 = ja ∧ stmkGeltung ⟨2026, 3, 2⟩ true 50 50 = nein ∧
      stmkGeltung ⟨2026, 3, 2⟩ false 70 30 = nein ∧ stmkGeltung ⟨2008, 12, 22⟩ true 70 30 = offen ∧
      stmkGeltung ⟨2008, 12, 23⟩ true 70 30 = ja := by
  decide

/-- **Beispiel:** Entgelt 90 000 Cent gegen eine Obergrenze von 100 000 Cent: zulässig; 110 000 nicht; ohne Betrag offen. -/
theorem stmk_entgelt_beispiel :
    stmkHoechstbezugGewahrt ⟨2026, 3, 2⟩ 100000 (some 100000) = ja ∧ stmkHoechstbezugGewahrt ⟨2026, 3, 2⟩ 100001 (some 100000) = nein ∧
      stmkHoechstbezugGewahrt ⟨2026, 3, 2⟩ 90000 none = offen ∧ stmkHoechstbezugGewahrt ⟨2008, 12, 22⟩ 1 (some 100000) = offen := by
  decide

/-- Burgenland § 1 lit a und lit b: Unternehmung mit eigener Rechtspersönlichkeit unter der Kontrolle des Rechnungshofes. Lit a: die
Beteiligung des Landes oder der burgenländischen Gemeinden (je für sich gerechnet) ist größer als die Summe der anderen
Gebietskörperschaften. Lit b: Land und Gemeinden zusammen sind größer. Die Geltung ist die Disjunktion beider Fälle.
@key 10000516/p1@LBG12007124 -/
def bgldBeteiligung (rhKontrolle : Bool) (land gemeinden andere : Nat) : Bool :=
  rhKontrolle && (decide (andere < land) || decide (andere < gemeinden) || decide (andere < land + gemeinden))

/-- Burgenland § 1 für einen Vertrag, der am Tag `abschluss` geschlossen wird: `offen` vor dem 1. 1. 1999.
@key 10000516/p1@LBG12007124 -/
def bgldGeltung (abschluss : Datum) (rhKontrolle : Bool) (land gemeinden andere : Nat) : Wertung :=
  if !Datum.le ⟨1999, 1, 1⟩ abschluss then offen
  else if bgldBeteiligung rhKontrolle land gemeinden andere then ja else nein

/-- Burgenland § 1: Die Geltung verlangt, dass die gemeinsame Beteiligung von Land und Gemeinden die Summe der anderen übersteigt. -/
theorem bgld_geltung_nur_gemeinsam (rh : Bool) (land gemeinden andere : Nat)
    (h : bgldBeteiligung rh land gemeinden andere = true) : andere < land + gemeinden := by
  cases rh <;> simp [bgldBeteiligung] at h <;> omega

/-- **Beispiel:** Gemeinden allein halten 60 gegen 40 anderer: Geltung, auch ohne das Land. Land 30 und Gemeinden 30 zusammen
gegen 60 anderer: keine Geltung; gegen 59: Geltung. -/
theorem bgld_geltung_beispiel :
    bgldGeltung ⟨2026, 3, 2⟩ true 0 60 40 = ja ∧ bgldGeltung ⟨2026, 3, 2⟩ true 30 30 60 = nein ∧
      bgldGeltung ⟨2026, 3, 2⟩ true 30 30 59 = ja ∧ bgldGeltung ⟨1998, 12, 31⟩ true 30 30 59 = offen := by
  decide

end AustrianLawLean.StBesG.Geltungsbereich
