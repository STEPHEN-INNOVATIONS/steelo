<template>
    <div class="layout-px-spacing">
        <portal to="breadcrumb">
            <ul class="navbar-nav flex-row">
                <li>
                    <div class="page-header">
                        <nav class="breadcrumb-one" aria-label="breadcrumb">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="javascript:;">Bookings</a></li>
                                <li class="breadcrumb-item active" aria-current="page"><span>View Bookings</span></li>
                            </ol>
                        </nav>
                    </div>
                </li>
            </ul>
        </portal>
        <div v-if="isLoading" style="height: 80vh;" class="d-flex justify-content-center align-items-center">
            <div class="loader multi-loader mx-auto"></div>
        </div>

        <div v-else class="row layout-top-spacing">
            <div class="col-xl-12 col-lg-12 col-sm-12 layout-spacing">
                <div class="panel br-6 p-0">
                    <div class="custom-table">
                        <div class="table-header">
                            <div class="d-flex align-items-center">
                                <span>Results :</span>
                                <span class="ml-2">
                                    <b-select v-model="table_option.page_size" class="h-auto">
                                        <b-select-option value="5">5</b-select-option>
                                        <b-select-option value="10">10</b-select-option>
                                        <b-select-option value="20">20</b-select-option>
                                        <b-select-option value="50">50</b-select-option>
                                    </b-select>
                                </span>
                            </div>
                            <div class="header-search">
                                <b-input v-model="table_option.search_text" size="sm" placeholder="Search..." />
                                <div class="search-image">
                                    <svg
                                        xmlns="http://www.w3.org/2000/svg"
                                        width="24"
                                        height="24"
                                        viewBox="0 0 24 24"
                                        fill="none"
                                        stroke="currentColor"
                                        stroke-width="2"
                                        stroke-linecap="round"
                                        stroke-linejoin="round"
                                        class="feather feather-search"
                                    >
                                        <circle cx="11" cy="11" r="8"></circle>
                                        <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                                    </svg>
                                </div>
                            </div>
                        </div>

                        <b-table
    ref="basic_table"
    responsive
    :items="bookings"
    :fields="columns"
    :per-page="table_option.page_size"
    :current-page="table_option.current_page"
    :filter="table_option.search_text"
    sort-by="created_at"
    :sort-desc="true"
    :show-empty="true"
    @filtered="on_filtered"
    :tbody-tr-class="rowClass"
>
    <template #cell(email)="row">
        <a :href="'mailto:' + row.item.email">{{ row.item.email }}</a>
    </template>

    <template #cell(phone)="row">
        <a :href="'tel:' + row.item.phone">{{ row.item.phone }}</a>
    </template>

    <template #cell(status)="row">
        <div v-if="row.item.status === 1">
            <span class="badge badge-success">Accepted</span>
        </div>
        <div v-else>
            <b-form-select
                :value="row.item.status"
                @change="(newStatus) => confirmStatusChange(row.item, newStatus)"
            >
                <b-form-select-option :value="0">Pending</b-form-select-option>
                <b-form-select-option :value="1">Accepted</b-form-select-option>
            </b-form-select>
        </div>
    </template>

    <template #cell(action)="row">
        <b-button variant="primary" size="sm" @click="setModalData(
            row.item.id,
            row.item.title,
            row.item.first_name,
            row.item.last_name,
            row.item.email,
            row.item.phone,
            row.item.gender,
            row.item.dob,
            row.item.destination,
            row.item.city,
            row.item.address1,
            row.item.address2,
            row.item.packages,
          //  row.item.status,
          //  row.item.deleted
        )">View</b-button>
    </template>

    <template #cell(deleted)="row">
        <b-button variant="danger" size="sm" @click="deleteBooking(row.item.id)">Delete</b-button>
    </template>
</b-table>


                        <div class="table-footer">
                            <div class="dataTables_info">Showing {{ meta.total_items ? meta.start_index + 1 : 0 }} to {{ meta.end_index + 1 }} of {{ meta.total_items }}</div>
                            <div class="paginating-container pagination-solid flex-column align-items-right">
                                <b-pagination
                                    v-model="table_option.current_page"
                                    :total-rows="table_option.total_rows"
                                    :per-page="table_option.page_size"
                                    prev-text="Prev"
                                    next-text="Next"
                                    first-text="First"
                                    last-text="Last"
                                    first-class="first"
                                    prev-class="prev"
                                    next-class="next"
                                    last-class="last"
                                    class="rounded"
                                >
                                    <template #first-text>
                                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 19l-7-7 7-7m8 14l-7-7 7-7" />
                                        </svg>
                                    </template>
                                    <template #prev-text>
                                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
                                        </svg>
                                    </template>
                                    <template #next-text>
                                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                                        </svg>
                                    </template>
                                    <template #last-text>
                                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 5l7 7-7 7M5 5l7 7-7 7" />
                                        </svg>
                                    </template>
                                </b-pagination>
                            </div>
                        </div>
                    </div>
<b-modal id="modalView" size="lg" centered hide-footer cancel-only :title="'Record : ' + modalData.first_name + ' ' + modalData.last_name">
    <b-container fluid>
        <b-row class="mb-2 text-center">
            <b-col cols="3">Title</b-col>
            <b-col>
                <b-form-select v-model="modalData.title" class="form-control form-control-sm">
                    <b-form-select-option value="Mr">Mr</b-form-select-option>
                    <b-form-select-option value="Mrs">Mrs</b-form-select-option>
                    <b-form-select-option value="Ms">Ms</b-form-select-option>
                </b-form-select>
            </b-col>
        </b-row>
        <b-row class="mb-2 text-center">
            <b-col cols="3">First Name</b-col>
            <b-col><b-input v-model="modalData.first_name" class="form-control form-control-sm" /></b-col>
        </b-row>
        <b-row class="mb-2 text-center">
            <b-col cols="3">Last Name</b-col>
            <b-col><b-input v-model="modalData.last_name" class="form-control form-control-sm" /></b-col>
        </b-row>
        <b-row class="mb-2 text-center">
            <b-col cols="3">Email</b-col>
            <b-col><b-input v-model="modalData.email" class="form-control form-control-sm" /></b-col>
        </b-row>
        <b-row class="mb-2 text-center">
            <b-col cols="3">Phone</b-col>
            <b-col><b-input v-model="modalData.phone" class="form-control form-control-sm" /></b-col>
        </b-row>
        <b-row class="mb-2 text-center">
            <b-col cols="3">Gender</b-col>
            <b-col>
                <b-form-select v-model="modalData.gender" class="form-control form-control-sm">
                    <b-form-select-option value="Male">Male</b-form-select-option>
                    <b-form-select-option value="Female">Female</b-form-select-option>
                </b-form-select>
            </b-col>
        </b-row>
        <b-row class="mb-2 text-center">
            <b-col cols="3">Date of Birth</b-col>
            <b-col><b-input type="date" v-model="modalData.dob" class="form-control form-control-sm" /></b-col>
        </b-row>
        <b-row class="mb-2 text-center">
            <b-col cols="3">Destination</b-col>
            <b-col><b-input v-model="modalData.destination" class="form-control form-control-sm" /></b-col>
        </b-row>
        <b-row class="mb-2 text-center">
            <b-col cols="3">City</b-col>
            <b-col><b-input v-model="modalData.city" class="form-control form-control-sm" /></b-col>
        </b-row>
        <b-row class="mb-2 text-center">
            <b-col cols="3">Address 1</b-col>
            <b-col><b-input v-model="modalData.address1" class="form-control form-control-sm" /></b-col>
        </b-row>
        <b-row class="mb-2 text-center">
            <b-col cols="3">Address 2</b-col>
            <b-col><b-input v-model="modalData.address2" class="form-control form-control-sm" /></b-col>
        </b-row>
        <b-row class="mb-2 text-center">
            <b-col cols="3">Packages</b-col>
            <b-col><b-input v-model="modalData.packages" class="form-control form-control-sm" /></b-col>
        </b-row>
    </b-container>

    <div class="d-flex justify-content-end flex-row">
        <b-button variant="outline-info" class="custom-dropdown my-3 mx-1" @click="updateBooking">Update</b-button>
        <b-button variant="outline-warning" class="my-3 mx-1" @click="$bvModal.hide('modalView')">Cancel</b-button>
    </div>
</b-modal>
                    </div> 
                </div> 
            </div> 
        </div> 
   
</template>



<script>
export default {
    metaInfo: { title: 'View Bookings' },
    data() {
        return {
            bookings: [],
            columns: [],
            table_option: { total_rows: 0, current_page: 1, page_size: 10, search_text: '' },
            meta: {},
            modalData: {
             title: '',
             first_name: '',
             last_name: '',
             email: '',
            phone: '',
            gender: '',
             dob: '',
            destination: '',
            city: '',
            address1: '',
            address2: '',
            packages: '',
            },
            codes: [],
            originalStatus: null,
            isLoading: false,
        };
    },
    watch: {
        table_option: {
            handler() {
                this.get_meta();
            },
            deep: true
        }
    },
    mounted() {
        this.fetchBookings();
    },
    methods: {
        fetchBookings() {
            axios.get("/admin/fetch/bookings")
                .then((res) => {
                    if (res.status === 200) {
                        this.bookings = res.data;
                        this.bind_data();
                    }
                }).catch(err => console.log("error:" + err));
        },
        bind_data() {
    this.columns = [
        { key: 'title', label: 'Title', sortable: true },
        { key: 'first_name', label: 'First Name', sortable: true },
        { key: 'last_name', label: 'Last Name', sortable: true },
        { key: 'email', label: 'Email', sortable: true },
        { key: 'phone', label: 'Phone', sortable: true },
        { key: 'gender', label: 'Gender', sortable: true },
        { key: 'dob', label: 'Date of Birth', sortable: true },
        { key: 'destination', label: 'Destination', sortable: true },
        { key: 'city', label: 'City', sortable: true },
        { key: 'address1', label: 'Address 1', sortable: true },
        { key: 'address2', label: 'Address 2', sortable: true },
        { key: 'packages', label: 'Packages', sortable: true },
        { key: 'action', label: 'Actions', class: 'actions text-center' },
        { key: 'deleted', label: 'Delete', class: 'actions text-center' }
    ];
    
    this.table_option.total_rows = this.bookings.length;
    this.get_meta();
},

setModalData(
    id,
    title,
    first_name,
    last_name,
    email,
    phone,
    gender,
    dob,
    destination,
    city,
    address1,
    address2,
    packages,
    status,
    deleted
) {
    this.modalData.id = id;
    this.modalData.title = title;
    this.modalData.first_name = first_name;
    this.modalData.last_name = last_name;
    this.modalData.email = email;
    this.modalData.phone = phone;
    this.modalData.gender = gender;
    this.modalData.dob = dob;
    this.modalData.destination = destination;
    this.modalData.city = city;
    this.modalData.address1 = address1;
    this.modalData.address2 = address2;
    this.modalData.packages = packages;
    this.modalData.status = status;
    this.modalData.deleted = deleted;

    this.$bvModal.show('modalView');
},
        confirmStatusChange(booking, newStatus) {
            this.originalStatus = booking.status;
            if (newStatus === 1) {
                Swal.fire({
                    title: 'Are you sure?',
                    text: "Do you want to change the status to Accepted?",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Yes, change it!'
                }).then(result => {
                    if (result.isConfirmed) {
                        this.updateStatus(booking, newStatus);
                    } else {
                        booking.status = this.originalStatus;
                    }
                });
            } else {
                booking.status = this.originalStatus;
                this.fetchBookings();
            }
        },
        updateStatus(booking, newStatus) {
            this.isLoading = true;
            axios.post(`/admin/bookings/${booking.id}/update-status`, { status: newStatus })
                .then(res => {
                    if (res.status === 200) {
                        booking.status = newStatus;
                        Swal.fire({ icon: 'success', title: 'Success', text: 'Booking Status updated successfully', timer: 2000, showConfirmButton: false });
                    }
                    this.isLoading = false;
                }).catch(() => {
                    Swal.fire({ icon: 'error', title: 'Error', text: 'Failed to update status', timer: 2000, showConfirmButton: false });
                    this.isLoading = false;
                });
        },
        rowClass(item) {
            return item?.status === 1 ? 'accepted-status-row' : '';
        },
        updateBooking() {
            axios.post("/admin/update/booking", this.modalData)
                .then(res => {
                    if (res.status === 200 && res.data.message === 'Booking details updated successfully') {
                        $("#edit_cancel").click();
                        this.fetchBookings();
                        Swal.fire({ icon: "success", title: this.$t('Successfully_Updated'), showConfirmButton: false, timer: 1500 });
                    } else {
                        Swal.fire(this.$t('error'), this.$t('Booking_update_unsuccessfull'), this.$t('error'));
                    }
                })
                .catch(err => {
                    if (err.response.status === 422) this.errors = err.response.data.errors;
                    Swal.fire({ title: this.$t('error'), icon: 'error', showConfirmButton: false, timer: 1000 });
                    $("#edit_cancel").click();
                    this.$bvModal.show('modalView');
                });
        },
        deleteBooking(id) {
            Swal.fire({
                title: "Are you sure?",
                text: "You won't be able to revert this!",
                icon: "warning",
                showCancelButton: true,
                confirmButtonColor: "#3085d6",
                cancelButtonColor: "#d33",
                confirmButtonText: "Yes!"
            }).then(result => {
                if (result.isConfirmed) {
                    axios.post("/admin/destroy/booking", { id })
                        .then(res => {
                            if (res.status === 200 ) {
                                Swal.fire("Deleted!", "Record has been deleted.", "success");
                                this.fetchBookings();
                            } else {
                                Swal.fire("Error", "Record deleted unsuccessfully!", "error");
                            }
                        }).catch(() => {
                            Swal.fire("Error", "Record destroy unsuccessful!", "error");
                        });
                }
            });
        },
        refresh_table(total) {
            this.table_option.total_rows = total;
            this.table_option.currentPage = 1;
        },
        on_filtered(filtered_items) {
            this.refresh_table(filtered_items.length);
        },
        get_meta() {
            const totalPages = Math.max(Math.ceil(this.table_option.total_rows / this.table_option.page_size), 1);
            const maxSize = 5;
            let startPage = Math.max(this.table_option.current_page - Math.floor(maxSize / 2), 1);
            let endPage = startPage + maxSize - 1;

            if (endPage > totalPages) {
                endPage = totalPages;
                startPage = Math.max(endPage - maxSize + 1, 1);
            }

            const startIndex = (this.table_option.current_page - 1) * this.table_option.page_size;
            const endIndex = Math.min(startIndex + this.table_option.page_size - 1, this.table_option.total_rows - 1);

            this.meta = {
                total_items: this.table_option.total_rows,
                current_page: this.table_option.current_page,
                page_size: this.table_option.page_size,
                total_pages: totalPages,
                start_page: startPage,
                end_page: endPage,
                start_index: startIndex,
                end_index: endIndex,
                pages: Array.from({ length: endPage + 1 - startPage }, (_, i) => startPage + i)
            };
        }
    }
};
</script>

<style>
.accepted-status-row {
    background-color: lightgreen;
}
</style>
