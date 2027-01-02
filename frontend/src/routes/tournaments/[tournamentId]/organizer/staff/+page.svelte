<script lang="ts">
	import Svelecte from 'svelecte';
	import type { PageProps } from './$types';
	import { v1Api } from '#lib/api/v1.ts';
	import type { UserInfo, UsersResponse } from '#lib/api/v1ApiTypes.ts';
	import FontAwesomeIcon from '#lib/components/FontAwesomeIcon.svelte';
	import type { Staff } from '#lib/model/Staff.ts';
	import { betaApi } from '#lib/api/beta.ts';
	import { globalMessages } from '#lib/utils/GlobalMessageState.svelte.ts';

	interface UserSearchOption {
		label: string;
		value: UserInfo;
	}

	let { data, params }: PageProps = $props();

	// svelte-ignore state_referenced_locally
	let staff = $state<Staff[]>(data.staff);
	let selectedUser = $state<UserInfo | null>(null);

	export function transformUserLookup(response: UsersResponse): UserSearchOption[] {
		return response.data.map((u) => {
			return { label: u.attributes.nrdb_username, value: u };
		});
	}

	function addStaff() {
		try {
			if (!selectedUser || !selectedUser.id) {
				return;
			}

			const selectedUserId = parseInt(selectedUser.id);
			if (staff.find((s) => s.user_id === selectedUserId)) {
				return;
			}

			staff = [
				...staff,
				{
					id: 0,
					role: 'assistant',
					tournament_id: parseInt(params.tournamentId),
					user_id: selectedUserId,
					nrdb_username: selectedUser.attributes.nrdb_username
				}
			];
		} finally {
			// Deselect the user
			selectedUser = null;
		}
	}

	function removeStaff(staffMember: Staff) {
		staff = staff.filter((s) => s.user_id !== staffMember.user_id);
	}

	async function save() {
		const success = await betaApi.saveStaff(parseInt(params.tournamentId), staff);
		if (success) {
			globalMessages.infos = ['Staff saved.'];
		}
	}
</script>

<div class="col-12">
	<h2>Staff</h2>

	<!-- User search -->
	<div class="d-flex">
		<Svelecte
			controlClass="form-control"
			placeholder="Enter NRDB username"
			fetch={v1Api.buildUrl(`/public/users?filter[nrdb_username][match]=[query]`)}
			fetchCallback={transformUserLookup}
			labelField="label"
			valueField="value"
			bind:value={selectedUser}
			keepSelectionInList={false}
		/>
		<button
			type="button"
			title="Add user to staff"
			class="btn btn-primary ml-2"
			onclick={addStaff}
		>
			<FontAwesomeIcon icon="plus" /> Add to staff
		</button>
	</div>

	<!-- Staff roles -->
	<table class="table table-striped">
		<thead>
			<tr>
				<th>User</th>
				<th class="text-center">Organizer</th>
				<th class="text-center">Administrator</th>
				<th class="text-center">Assistant</th>
				<th></th>
			</tr>
		</thead>
		<tbody>
			{#each staff as s (s.user_id)}
				<tr>
					<td class="align-middle">{s.nrdb_username}</td>
					<td class="text-center align-middle">
						<input
							type="radio"
							bind:group={s.role}
							value="organizer"
							checked={s.role === 'organizer'}
						/>
					</td>
					<td class="text-center align-middle">
						<input
							type="radio"
							bind:group={s.role}
							value="administrator"
							checked={s.role === 'administrator'}
						/>
					</td>
					<td class="text-center align-middle">
						<input
							type="radio"
							bind:group={s.role}
							value="assistant"
							checked={s.role === 'assistant'}
						/>
					</td>
					<td class="text-center align-middle">
						<button
							type="button"
							title="Remove from staff"
							class="btn btn-danger"
							onclick={() => removeStaff(s)}
						>
							<FontAwesomeIcon icon="trash" />
						</button>
					</td>
				</tr>
			{/each}
		</tbody>
	</table>
	<div>
		<button type="button" title="Save" class="btn btn-primary float-right" onclick={save}>
			<FontAwesomeIcon icon="floppy-o" /> Save
		</button>
	</div>
</div>
