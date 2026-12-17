"""A character's ragdoll bodies and the NPC part group each one is in, from its chrbnd's cXXXX.hkxpwv.

NpcParam's damageRate_DamageGroupN / staminaDamageRate_DamageGroupN multiply what a hit on a body in group N does
(Gyoubu: hits on him rather than his horse do x3 posture damage). The layout follows Smithbox's HKXPWV definition
(Assets/MODEL/HKXPWV): a 0x20-byte header with three counts at 6, then BoneMapEntries (4 bytes each),
AnimBoneEntries (8 bytes) and RagdollBoneEntries (16 bytes: RagdollParamID s16, DamageAnimID u16, then two u8s).
The part group is the second u8, not the first that Smithbox names NPCPartGroupIndex: a model viewer's damage groups
for Gyoubu match it (his forearms and hands are in group 3 with his legs, not group 2 with his head and chest).
Only its low four bits are the group: the Guardian Ape's neck has 0x37 and is group 7, the Blazing Bull's torch
0x30, group 0.
The ragdoll entries have no names; they follow the order of the "Ragdoll_..." body names in the chrbnd's cXXXX.hkx,
which for every model checked gives whole limbs one group.
"""

import re
import struct

from gamedata import paths
from gamedata.archives import open_bnd


def part_groups(chr_name):
    """[(ragdoll body name, NPC part group)] for a model like "c5080"; [] if it has no hkxpwv. Group 0 is none."""
    files = dict(open_bnd(paths.CHR / f"{chr_name}.chrbnd.dcx").items())
    pwv, hkx = files.get(f"{chr_name}.hkxpwv"), files.get(f"{chr_name}.hkx")
    if not pwv or not hkx:
        return []
    bone_maps, anim_bones, ragdoll_bones = struct.unpack_from("<HHH", pwv, 6)
    start = 0x20 + bone_maps * 4 + anim_bones * 8
    groups = [pwv[start + 16 * i + 5] & 0x0F for i in range(ragdoll_bones)]
    names = [s.decode() for s in re.findall(rb"Ragdoll_[ -~]+?(?=[^ -~])", hkx) if b"Constraint" not in s]
    if len(names) < ragdoll_bones:
        return []
    return list(zip((n.removeprefix("Ragdoll_") for n in names[:ragdoll_bones]), groups, strict=True))
