import AustrianLawLean.Draussen.Begriffe
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Kampierverordnung 1985: Übernachten an öffentlichen Orten

Verordnung des Magistrats der Stadt Wien vom 7. März 1985 betreffend das Verbot des Kampierens (ABl der Stadt Wien Nr 12/1985)
in der Fassung ABl Nr 40/1996. Die Verordnung steht nicht im konsolidierten Landesrecht des RIS, sie hat deshalb keine
Dokumentnummer und keinen Eintrag in `stand/`. Wortlaut: vollständig wiedergegeben im Antrag des Verwaltungsgerichtes Wien an
den VfGH, GZ VGW-001/016/2971/2018 (verwaltungsgericht.wien.gv.at), abgerufen am 26. Dezember 2026; § 1 stimmt mit
oesterreich.gv.at, ‚Campen in Wien‘ (Stand 16. März 2026), überein.

Zitate (Wortlaut):
* **§ 1:** „Außerhalb von Campingplätzen ist an im Freien gelegenen öffentlichen Orten verboten“: Schlafsäcke auflegen und
  benützen (Z 1), Zelte aufstellen und benützen (Z 2), Pkw, Omnibusse, Kombis, Wohnmobile, Wohnwagen oder Anhänger „zu
  Wohnzwecken sowie deren Benützen zum Wohnen (Schlafen)“ (Z 3).
* **§ 2 Z 1:** Kein Verbot für Handlungen „in unmittelbarem örtlichem Zusammenhang mit einer erlaubten Tätigkeit“.

## Rechtsprechung

* VfGH 3. 10. 2019, V11/2019 (ECLI:AT:VFGH:2019:V11.2019): Gegen § 1 Z 3 bestehen keine Bedenken. Das Verbot gilt nicht für
  private Liegenschaften; das Schlafen im Fahrzeug verstößt nur dagegen, wenn es einem Wohnzweck dient.

## Befunde

* **Befund:** Im Freien an öffentlichen Orten darf man in ganz Wien weder im Zelt noch im Auto oder Wohnmobil übernachten
  (`kampier_oeffentlich`); auf privatem Grund gilt die Verordnung nicht (`kampier_privat`).

## Nicht modelliert

* Was ein öffentlicher Ort ist; § 2 Z 2 (schon nach gesundheitspolizeilichen Vorschriften verbotene Handlungen); Strafe (§ 3).
* Fassungen vor 1997: Ergebnis `none`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übernachten an öffentlichen Orten (Wiener Kampierverordnung 1985) | `kampier_oeffentlich`, `kampier_privat`

set_option autoImplicit false

namespace AustrianLawLean.WrKampierV.Verbot

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Draussen

/-- § 1 Z 1 bis 3: Womit man übernachtet. -/
inductive Gegenstand where
  | schlafsack
  | zelt
  /-- Pkw, Omnibus, Kombi, Wohnmobil, Wohnwagen oder Anhänger, zu Wohnzwecken abgestellt oder zum Wohnen benützt. -/
  | fahrzeugZumWohnen
  deriving DecidableEq, Repr

/-- Ab diesem Tag gilt die Fassung ABl Nr 40/1996 jedenfalls. -/
def stand1997 : Datum := ⟨1997, 1, 1⟩

/-- §§ 1, 2 Z 1: Verboten an im Freien gelegenen öffentlichen Orten außerhalb von Campingplätzen, außer im Zusammenhang mit einer
erlaubten Tätigkeit. `none`: vor der hier gelesenen Fassung. -/
def verboten (stichtag : Datum) (oeffentlich erlaubteTaetigkeit : Bool) (_g : Gegenstand) : Option Wertung :=
  if Datum.le stand1997 stichtag then some (Wertung.ofBool (oeffentlich && !erlaubteTaetigkeit)) else none

/-- **Satz:** An öffentlichen Orten ist jede der drei Arten verboten. -/
theorem kampier_oeffentlich (g : Gegenstand) : verboten ⟨2026, 12, 26⟩ true false g = some .ja := by
  cases g <;> decide

/-- **Satz:** Auf privatem Grund und im Zusammenhang mit einer erlaubten Tätigkeit nicht; vor 1997 keine Antwort, ab dem 1. Jänner 1997 schon. -/
theorem kampier_privat (g : Gegenstand) :
    verboten ⟨2026, 12, 26⟩ false false g = some .nein ∧ verboten ⟨2026, 12, 26⟩ true true g = some .nein ∧
    verboten ⟨1996, 12, 31⟩ true false g = none ∧
    verboten ⟨1997, 1, 1⟩ true false g = some .ja := by
  cases g <;> decide

/-- Die Verordnung verbietet das Schlafen im Auto an öffentlichen Orten. -/
def autoSchlafen : AutoRegel := .verbotenOeffentlich

end AustrianLawLean.WrKampierV.Verbot
